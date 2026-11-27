`timescale 1ns / 1ps

module can_fsm (
    input  wire        clk,
    input  wire        rst_n,

    // BTL interface
    input  wire        sample_point,
    input  wire        bit_end,
    input  wire        rx_sample,
    input  wire        hard_sync_done,
    output reg         sync_req,

    // Bit stuff interface
    input  wire        stuff_inserted,
    input  wire        tx_stuff_req,
    input  wire        rx_expect_stuff,
    input  wire        rx_stuff_bit,
    input  wire        rx_destuffed_valid,
    input  wire        stuff_error,
    output reg         stuff_en,
    output reg         stuff_reset,

    // CRC interface
    output reg         crc_init,
    output reg         crc_en,
    output reg         crc_bit_in,
    input  wire [14:0] crc_val,

    // Error handler interface
    input  wire        is_error_active,
    input  wire        is_bus_off,
    output reg         err_tx_pulse,
    output reg         ack_err_pulse,       // Rule 3 Exception 1 ACK error
    output reg         err_rx_pulse,
    output reg         err_rx_severe_pulse, // Rules 2, 5, 6 severe RX error (+8)
    output reg         tx_success_pulse,
    output reg         rx_success_pulse,

    // Host TX interface
    input  wire        tx_start,
    input  wire        loopback_en,     // Self-test / loopback mode
    input  wire        tx_ide,          // 0=Standard (11-bit), 1=Extended (29-bit)
    input  wire        tx_rtr,          // 0=Data Frame, 1=Remote Frame
    input  wire [10:0] tx_id,           // Base 11-bit ID [28:18]
    input  wire [17:0] tx_ext_id,       // Extension 18-bit ID [17:0] (CAN 2.0B only)
    input  wire [3:0]  tx_dlc,
    input  wire [63:0] tx_data,
    input  wire        tx_bit_bus,      // Actual transmitted bit on bus from bit stuffer

    // Host RX interface
    output reg         rx_valid,
    output reg         rx_ide,          // Frame type received: 0=std, 1=ext
    output reg         rx_rtr,          // Remote frame received: 0=data, 1=remote
    output reg  [10:0] rx_id,           // Base 11-bit ID
    output reg  [17:0] rx_ext_id,       // Extension 18-bit ID (valid when rx_ide=1)
    output reg  [3:0]  rx_dlc,
    output reg  [63:0] rx_data,

    // CAN TX bit output to stuffer
    output reg         tx_bit,
    output reg         tx_active,
    output reg         busy,
    output wire        bus_idle
);

    // States
    localparam S_IDLE         = 5'd0;
    localparam S_SOF          = 5'd1;
    localparam S_ID           = 5'd2;
    localparam S_SRR          = 5'd3;
    localparam S_IDE          = 5'd4;
    localparam S_EXT_ID       = 5'd5;
    localparam S_EXT_RTR      = 5'd6;
    localparam S_R1           = 5'd7;
    localparam S_R0           = 5'd8;
    localparam S_DLC          = 5'd9;
    localparam S_DATA         = 5'd10;
    localparam S_CRC          = 5'd11;
    localparam S_CRC_DELIM    = 5'd12;
    localparam S_ACK_SLOT     = 5'd13;
    localparam S_ACK_DELIM    = 5'd14;
    localparam S_EOF          = 5'd15;
    localparam S_INTERMISSION = 5'd16;
    localparam S_ERROR_FLAG   = 5'd17;
    localparam S_ERROR_DELIM  = 5'd18;

    reg [4:0]  state;
    reg [5:0]  bit_cnt;
    reg        transmitting;
    reg [14:0] rx_crc_latch;
    reg [13:0] tx_crc_shift;
    reg [5:0]  total_data_bits;
    reg        frame_ide;              // latched IDE bit of current frame
    reg        srr_bit;                // latched SRR bit (std RTR)
    reg        tx_pending;             // latched tx_start pulse
    reg        crc_trailing_stuff;     // trailing stuff bit after 15th CRC bit
    reg        delim_rec_seen;         // first recessive bit observed in S_ERROR_DELIM
    reg        delim_first_checked;    // 1st bit of error delimiter evaluated for Rule 2

    wire       is_rtr_frame   = transmitting ? tx_rtr : rx_rtr;
    wire       bit_advance_en = transmitting ? (!tx_stuff_req) : (!rx_stuff_bit);
    assign     bus_idle       = (state == S_IDLE) || (state == S_INTERMISSION && bit_cnt == 6'd0);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state               <= S_IDLE;
            bit_cnt             <= 6'd0;
            transmitting        <= 1'b0;
            tx_bit              <= 1'b1;
            tx_active           <= 1'b0;
            busy                <= 1'b0;
            sync_req            <= 1'b0;
            stuff_en            <= 1'b0;
            stuff_reset         <= 1'b1;
            crc_init            <= 1'b1;
            crc_en              <= 1'b0;
            crc_bit_in          <= 1'b0;
            err_tx_pulse        <= 1'b0;
            ack_err_pulse       <= 1'b0;
            err_rx_pulse        <= 1'b0;
            err_rx_severe_pulse <= 1'b0;
            tx_success_pulse    <= 1'b0;
            rx_success_pulse    <= 1'b0;
            rx_valid            <= 1'b0;
            rx_ide              <= 1'b0;
            rx_rtr              <= 1'b0;
            srr_bit             <= 1'b0;
            rx_id               <= 11'd0;
            rx_ext_id           <= 18'd0;
            rx_dlc              <= 4'd0;
            rx_data             <= 64'd0;
            total_data_bits     <= 6'd0;
            rx_crc_latch        <= 15'd0;
            tx_crc_shift        <= 14'd0;
            frame_ide           <= 1'b0;
            tx_pending          <= 1'b0;
            crc_trailing_stuff  <= 1'b0;
            delim_rec_seen      <= 1'b0;
            delim_first_checked <= 1'b0;
        end else begin
            // Latch 1-cycle tx_start pulse from host
            if (tx_start) begin
                tx_pending <= 1'b1;
            end

            if (is_bus_off) begin
                state              <= S_IDLE;
                tx_active          <= 1'b0;
                tx_bit             <= 1'b1;
                busy               <= 1'b0;
                stuff_en           <= 1'b0;
                stuff_reset        <= 1'b1;
                tx_pending         <= 1'b0;
                crc_trailing_stuff <= 1'b0;
            end else begin
                sync_req            <= 1'b0;
                crc_init            <= 1'b0;
                crc_en              <= 1'b0;
                err_tx_pulse        <= 1'b0;
                ack_err_pulse       <= 1'b0;
                err_rx_pulse        <= 1'b0;
                err_rx_severe_pulse <= 1'b0;
                tx_success_pulse    <= 1'b0;
                rx_success_pulse    <= 1'b0;
                rx_valid            <= 1'b0;
                stuff_reset         <= 1'b0;

                // Stuff error handling (active during stuffed fields up to CRC)
                if (sample_point && stuff_error &&
                    (state != S_ERROR_FLAG) && (state != S_ERROR_DELIM)) begin
                    if (transmitting) err_tx_pulse <= 1'b1;
                    else              err_rx_pulse <= 1'b1;
                    state              <= S_ERROR_FLAG;
                    bit_cnt            <= 6'd0;
                    stuff_en           <= 1'b0;
                    tx_active          <= 1'b1;
                    tx_bit             <= is_error_active ? 1'b0 : 1'b1;
                    crc_trailing_stuff <= 1'b0;
                end else begin
                case (state)
                    S_IDLE: begin
                        tx_active          <= 1'b0;
                        tx_bit             <= 1'b1;
                        busy               <= 1'b0;
                        stuff_en           <= 1'b0;
                        stuff_reset        <= 1'b1;
                        bit_cnt            <= 6'd0;
                        crc_trailing_stuff <= 1'b0;

                        // Incoming SOF takes priority over local TX
                        if (hard_sync_done || (sample_point && rx_sample == 1'b0)) begin
                            transmitting       <= 1'b0;
                            tx_active          <= 1'b0;
                            sync_req           <= 1'b0;
                            crc_init           <= 1'b1;
                            busy               <= 1'b1;
                            state              <= S_SOF;
                            stuff_en           <= 1'b1;
                            stuff_reset        <= 1'b0;
                            // Clear stale RX registers for new frame
                            rx_id              <= 11'd0;
                            rx_ext_id          <= 18'd0;
                            rx_data            <= 64'd0;
                            rx_rtr             <= 1'b0;
                            srr_bit            <= 1'b0;
                            frame_ide          <= 1'b0;
                            crc_trailing_stuff <= 1'b0;
                        end else if (tx_start || tx_pending) begin
                            tx_pending      <= 1'b0;
                            total_data_bits <= (tx_dlc > 4'd8 ? 6'd8 : {2'd0, tx_dlc}) * 6'd8;
                            transmitting    <= 1'b1;
                            tx_active       <= 1'b1;
                            tx_bit          <= 1'b0;
                            sync_req        <= 1'b1;
                            crc_init        <= 1'b1;
                            busy            <= 1'b1;
                            state           <= S_SOF;
                            stuff_en        <= 1'b1;
                            stuff_reset     <= 1'b0;
                            // Clear stale RX registers for new frame
                            rx_id              <= 11'd0;
                            rx_ext_id          <= 18'd0;
                            rx_data            <= 64'd0;
                            rx_rtr             <= 1'b0;
                            srr_bit            <= 1'b0;
                            frame_ide          <= 1'b0;
                            crc_trailing_stuff <= 1'b0;
                        end
                    end

                    S_SOF: begin
                        stuff_en <= 1'b1;
                        if (sample_point) begin
                            // Ignore SOF if sampled high (noise glitch)
                            if (!transmitting && !loopback_en && (rx_sample == 1'b1)) begin
                                state       <= S_IDLE;
                                busy        <= 1'b0;
                                stuff_en    <= 1'b0;
                                stuff_reset <= 1'b1;
                            end else begin
                                crc_en     <= 1'b1;
                                crc_bit_in <= 1'b0;
                                // TX bit error check
                                if (transmitting && !loopback_en && (tx_bit_bus != rx_sample)) begin
                                    err_tx_pulse       <= 1'b1;
                                    state              <= S_ERROR_FLAG;
                                    bit_cnt            <= 6'd0;
                                    stuff_en           <= 1'b0;
                                    tx_active          <= 1'b1;
                                    tx_bit             <= is_error_active ? 1'b0 : 1'b1;
                                    crc_trailing_stuff <= 1'b0;
                                end
                            end
                        end
                        if (bit_end && (state == S_SOF)) begin
                            state   <= S_ID;
                            bit_cnt <= 6'd10;
                            if (transmitting) tx_bit <= tx_id[10];
                        end
                    end

                    // 11-bit base ID (arbitration)
                    S_ID: begin
                        if (sample_point) begin
                            // Arbitration and bit-error check on bus
                            if (transmitting && !loopback_en) begin
                                if (tx_bit_bus == 1'b1 && rx_sample == 1'b0) begin
                                    transmitting <= 1'b0;
                                    tx_active    <= 1'b0;
                                    tx_pending   <= 1'b1;
                                end else if (tx_bit_bus == 1'b0 && rx_sample == 1'b1) begin
                                    err_tx_pulse       <= 1'b1;
                                    state              <= S_ERROR_FLAG;
                                    bit_cnt            <= 6'd0;
                                    stuff_en           <= 1'b0;
                                    tx_active          <= 1'b1;
                                    tx_bit             <= is_error_active ? 1'b0 : 1'b1;
                                    crc_trailing_stuff <= 1'b0;
                                end
                            end
                            if (rx_destuffed_valid && (state == S_ID)) begin
                                crc_en              <= 1'b1;
                                crc_bit_in          <= rx_sample;
                                rx_id[bit_cnt[3:0]] <= rx_sample;
                            end
                        end
                        if (bit_end && bit_advance_en && (state == S_ID)) begin
                            if (bit_cnt == 6'd0) begin
                                state <= S_SRR;
                                if (transmitting)
                                    tx_bit <= tx_ide ? 1'b1 : tx_rtr;
                            end else begin
                                bit_cnt <= bit_cnt - 6'd1;
                                if (transmitting) tx_bit <= tx_id[bit_cnt - 6'd1];
                            end
                        end
                    end

                    // SRR/RTR bit (arbitration)
                    S_SRR: begin
                        if (sample_point) begin
                            // Arbitration and Bit-Error checks
                            if (transmitting && !loopback_en) begin
                                if (tx_bit_bus == 1'b1 && rx_sample == 1'b0) begin
                                    transmitting <= 1'b0;
                                    tx_active    <= 1'b0;
                                    tx_pending   <= 1'b1;
                                end else if (tx_bit_bus == 1'b0 && rx_sample == 1'b1) begin
                                    err_tx_pulse       <= 1'b1;
                                    state              <= S_ERROR_FLAG;
                                    bit_cnt            <= 6'd0;
                                    stuff_en           <= 1'b0;
                                    tx_active          <= 1'b1;
                                    tx_bit             <= is_error_active ? 1'b0 : 1'b1;
                                    crc_trailing_stuff <= 1'b0;
                                end
                            end
                            if (rx_destuffed_valid && (state == S_SRR)) begin
                                crc_en     <= 1'b1;
                                crc_bit_in <= rx_sample;
                                srr_bit    <= rx_sample;
                            end
                        end
                        if (bit_end && bit_advance_en && (state == S_SRR)) begin
                            state <= S_IDE;
                            if (transmitting)
                                tx_bit <= tx_ide ? 1'b1 : 1'b0; // IDE bit
                        end
                    end

                    // IDE bit: 0=std, 1=ext (arbitration)
                    S_IDE: begin
                        if (sample_point) begin
                            // Arbitration and Bit-Error checks
                            if (transmitting && !loopback_en) begin
                                if (tx_bit_bus == 1'b1 && rx_sample == 1'b0) begin
                                    transmitting <= 1'b0;
                                    tx_active    <= 1'b0;
                                    tx_pending   <= 1'b1;
                                end else if (tx_bit_bus == 1'b0 && rx_sample == 1'b1) begin
                                    err_tx_pulse       <= 1'b1;
                                    state              <= S_ERROR_FLAG;
                                    bit_cnt            <= 6'd0;
                                    stuff_en           <= 1'b0;
                                    tx_active          <= 1'b1;
                                    tx_bit             <= is_error_active ? 1'b0 : 1'b1;
                                    crc_trailing_stuff <= 1'b0;
                                end
                            end
                            if (rx_destuffed_valid && (state == S_IDE)) begin
                                crc_en     <= 1'b1;
                                crc_bit_in <= rx_sample;
                                frame_ide  <= rx_sample;
                                if (!rx_sample) begin
                                    rx_rtr <= srr_bit; // Standard frame RTR
                                end
                            end
                        end
                        if (bit_end && bit_advance_en && (state == S_IDE)) begin
                            if (transmitting ? tx_ide : frame_ide) begin
                                state   <= S_EXT_ID;
                                bit_cnt <= 6'd17;
                                if (transmitting) tx_bit <= tx_ext_id[17];
                            end else begin
                                state   <= S_R0;
                                if (transmitting) tx_bit <= 1'b0; // r0 = dominant
                            end
                        end
                    end

                    // 18-bit extended ID (arbitration)
                    S_EXT_ID: begin
                        if (sample_point) begin
                            // Arbitration and Bit-Error checks
                            if (transmitting && !loopback_en) begin
                                if (tx_bit_bus == 1'b1 && rx_sample == 1'b0) begin
                                    transmitting <= 1'b0;
                                    tx_active    <= 1'b0;
                                    tx_pending   <= 1'b1;
                                end else if (tx_bit_bus == 1'b0 && rx_sample == 1'b1) begin
                                    err_tx_pulse       <= 1'b1;
                                    state              <= S_ERROR_FLAG;
                                    bit_cnt            <= 6'd0;
                                    stuff_en           <= 1'b0;
                                    tx_active          <= 1'b1;
                                    tx_bit             <= is_error_active ? 1'b0 : 1'b1;
                                    crc_trailing_stuff <= 1'b0;
                                end
                            end
                            if (rx_destuffed_valid && (state == S_EXT_ID)) begin
                                crc_en                  <= 1'b1;
                                crc_bit_in              <= rx_sample;
                                rx_ext_id[bit_cnt[4:0]] <= rx_sample;
                            end
                        end
                        if (bit_end && bit_advance_en && (state == S_EXT_ID)) begin
                            if (bit_cnt == 6'd0) begin
                                state <= S_EXT_RTR;
                                if (transmitting) tx_bit <= tx_rtr; // Extended RTR
                            end else begin
                                bit_cnt <= bit_cnt - 6'd1;
                                if (transmitting) tx_bit <= tx_ext_id[bit_cnt - 6'd1];
                            end
                        end
                    end

                    // Extended RTR bit (arbitration)
                    S_EXT_RTR: begin
                        if (sample_point) begin
                            // Arbitration and Bit-Error checks
                            if (transmitting && !loopback_en) begin
                                if (tx_bit_bus == 1'b1 && rx_sample == 1'b0) begin
                                    transmitting <= 1'b0;
                                    tx_active    <= 1'b0;
                                    tx_pending   <= 1'b1;
                                end else if (tx_bit_bus == 1'b0 && rx_sample == 1'b1) begin
                                    err_tx_pulse       <= 1'b1;
                                    state              <= S_ERROR_FLAG;
                                    bit_cnt            <= 6'd0;
                                    stuff_en           <= 1'b0;
                                    tx_active          <= 1'b1;
                                    tx_bit             <= is_error_active ? 1'b0 : 1'b1;
                                    crc_trailing_stuff <= 1'b0;
                                end
                            end
                            if (rx_destuffed_valid && (state == S_EXT_RTR)) begin
                                crc_en     <= 1'b1;
                                crc_bit_in <= rx_sample;
                                rx_rtr     <= rx_sample;
                            end
                        end
                        if (bit_end && bit_advance_en && (state == S_EXT_RTR)) begin
                            state <= S_R1;
                            if (transmitting) tx_bit <= 1'b0; // r1 reserved=0
                        end
                    end

                    // Reserved bit r1 (ext frame)
                    S_R1: begin
                        if (sample_point && rx_destuffed_valid) begin
                            crc_en     <= 1'b1;
                            crc_bit_in <= rx_sample;
                            // Bit error check
                            if (transmitting && !loopback_en && (tx_bit_bus != rx_sample)) begin
                                err_tx_pulse       <= 1'b1;
                                state              <= S_ERROR_FLAG;
                                bit_cnt            <= 6'd0;
                                stuff_en           <= 1'b0;
                                tx_active          <= 1'b1;
                                tx_bit             <= is_error_active ? 1'b0 : 1'b1;
                                crc_trailing_stuff <= 1'b0;
                            end
                        end
                        if (bit_end && bit_advance_en && (state == S_R1)) begin
                            state   <= S_DLC;
                            bit_cnt <= 6'd3;
                            if (transmitting) tx_bit <= tx_dlc[3];
                        end
                    end

                    // Reserved bit r0 (standard frame) - Non-arbitration
                    S_R0: begin
                        if (sample_point && rx_destuffed_valid) begin
                            crc_en     <= 1'b1;
                            crc_bit_in <= rx_sample;
                            // Bit error check
                            if (transmitting && !loopback_en && (tx_bit_bus != rx_sample)) begin
                                err_tx_pulse       <= 1'b1;
                                state              <= S_ERROR_FLAG;
                                bit_cnt            <= 6'd0;
                                stuff_en           <= 1'b0;
                                tx_active          <= 1'b1;
                                tx_bit             <= is_error_active ? 1'b0 : 1'b1;
                                crc_trailing_stuff <= 1'b0;
                            end
                        end
                        if (bit_end && bit_advance_en && (state == S_R0)) begin
                            state   <= S_DLC;
                            bit_cnt <= 6'd3;
                            if (transmitting) tx_bit <= tx_dlc[3];
                        end
                    end

                    // 4-bit DLC - Non-arbitration
                    S_DLC: begin
                        if (sample_point && rx_destuffed_valid) begin
                            crc_en               <= 1'b1;
                            crc_bit_in           <= rx_sample;
                            rx_dlc[bit_cnt[1:0]] <= rx_sample;
                            // Bit error check
                            if (transmitting && !loopback_en && (tx_bit_bus != rx_sample)) begin
                                err_tx_pulse       <= 1'b1;
                                state              <= S_ERROR_FLAG;
                                bit_cnt            <= 6'd0;
                                stuff_en           <= 1'b0;
                                tx_active          <= 1'b1;
                                tx_bit             <= is_error_active ? 1'b0 : 1'b1;
                                crc_trailing_stuff <= 1'b0;
                            end
                        end
                        if (bit_end && bit_advance_en && (state == S_DLC)) begin
                            if (bit_cnt == 6'd0) begin
                                // Bug 1 Fix: Remote Frame (RTR=1) carries no DATA field regardless of DLC
                                if (is_rtr_frame || ((transmitting ? tx_dlc : rx_dlc) == 4'd0)) begin
                                    state              <= S_CRC;
                                    bit_cnt            <= 6'd14;
                                    crc_trailing_stuff <= 1'b0;
                                    if (transmitting) begin
                                        tx_bit       <= crc_val[14];
                                        tx_crc_shift <= crc_val[13:0];
                                    end
                                end else begin
                                    state           <= S_DATA;
                                    total_data_bits <= ((transmitting ? tx_dlc : rx_dlc) > 4'd8 ? 6'd8 :
                                                       (transmitting ? {2'd0,tx_dlc} : {2'd0,rx_dlc})) * 6'd8;
                                    bit_cnt         <= 6'd0;
                                    if (transmitting) tx_bit <= tx_data[63];
                                end
                            end else begin
                                bit_cnt <= bit_cnt - 6'd1;
                                if (transmitting) tx_bit <= tx_dlc[bit_cnt - 6'd1];
                            end
                        end
                    end

                    // DATA Field - Non-arbitration
                    S_DATA: begin
                        if (sample_point && rx_destuffed_valid) begin
                            crc_en                  <= 1'b1;
                            crc_bit_in              <= rx_sample;
                            rx_data[6'd63 - bit_cnt] <= rx_sample;
                            // Bit error check
                            if (transmitting && !loopback_en && (tx_bit_bus != rx_sample)) begin
                                err_tx_pulse       <= 1'b1;
                                state              <= S_ERROR_FLAG;
                                bit_cnt            <= 6'd0;
                                stuff_en           <= 1'b0;
                                tx_active          <= 1'b1;
                                tx_bit             <= is_error_active ? 1'b0 : 1'b1;
                                crc_trailing_stuff <= 1'b0;
                            end
                        end
                        if (bit_end && bit_advance_en && (state == S_DATA)) begin
                            if (bit_cnt + 6'd1 >= total_data_bits) begin
                                state              <= S_CRC;
                                bit_cnt            <= 6'd14;
                                crc_trailing_stuff <= 1'b0;
                                if (transmitting) begin
                                    tx_bit       <= crc_val[14];
                                    tx_crc_shift <= crc_val[13:0];
                                end
                            end else begin
                                bit_cnt <= bit_cnt + 6'd1;
                                if (transmitting) tx_bit <= tx_data[63 - (bit_cnt + 6'd1)];
                            end
                        end
                    end

                    // 15-bit CRC Field
                    S_CRC: begin
                        if (sample_point && rx_destuffed_valid) begin
                            rx_crc_latch <= {rx_crc_latch[13:0], rx_sample};
                            // Bit error check during TX
                            if (transmitting && !loopback_en && (tx_bit_bus != rx_sample)) begin
                                err_tx_pulse       <= 1'b1;
                                state              <= S_ERROR_FLAG;
                                bit_cnt            <= 6'd0;
                                stuff_en           <= 1'b0;
                                tx_active          <= 1'b1;
                                tx_bit             <= is_error_active ? 1'b0 : 1'b1;
                                crc_trailing_stuff <= 1'b0;
                            end
                        end
                        if (bit_end && (state == S_CRC)) begin
                            if (transmitting) begin
                                if (tx_stuff_req) begin
                                    // Hold in S_CRC: can_bit_stuff inserts stuff bit
                                end else if (bit_cnt == 6'd0) begin
                                    state    <= S_CRC_DELIM;
                                    stuff_en <= 1'b0;
                                    tx_bit   <= 1'b1;
                                end else begin
                                    bit_cnt      <= bit_cnt - 6'd1;
                                    tx_bit       <= tx_crc_shift[13];
                                    tx_crc_shift <= {tx_crc_shift[12:0], 1'b0};
                                end
                            end else begin
                                // Bug 2 Fix: Track crc_trailing_stuff separately and evaluate:
                                // if (crc_trailing_stuff) -> else if (rx_stuff_bit) -> else if (bit_cnt == 0)
                                if (crc_trailing_stuff) begin
                                    crc_trailing_stuff <= 1'b0;
                                    state              <= S_CRC_DELIM;
                                    stuff_en           <= 1'b0;
                                    tx_bit             <= 1'b1;
                                end else if (rx_stuff_bit) begin
                                    // Intermediate stuff bit during CRC: hold bit_cnt
                                end else if (bit_cnt == 6'd0) begin
                                    if (rx_expect_stuff) begin
                                        crc_trailing_stuff <= 1'b1;
                                    end else begin
                                        state    <= S_CRC_DELIM;
                                        stuff_en <= 1'b0;
                                        tx_bit   <= 1'b1;
                                    end
                                end else begin
                                    bit_cnt <= bit_cnt - 6'd1;
                                end
                            end
                        end
                    end

                    // CRC Delimiter (1 bit recessive)
                    S_CRC_DELIM: begin
                        if (sample_point) begin
                            // Form Error: CRC delimiter must be recessive
                            if (rx_sample == 1'b0 && !loopback_en) begin
                                if (transmitting) err_tx_pulse <= 1'b1;
                                else              err_rx_pulse <= 1'b1;
                                state       <= S_ERROR_FLAG;
                                bit_cnt     <= 6'd0;
                                stuff_en    <= 1'b0;
                                tx_active   <= 1'b1;
                                tx_bit      <= is_error_active ? 1'b0 : 1'b1;
                            end
                        end
                        if (bit_end && (state == S_CRC_DELIM)) begin
                            state <= S_ACK_SLOT;
                            if (transmitting) begin
                                tx_bit    <= loopback_en ? 1'b0 : 1'b1;
                                tx_active <= loopback_en ? 1'b1 : 1'b0;
                            end else begin
                                if (rx_crc_latch == crc_val) begin
                                    tx_bit    <= 1'b0; // Dominant ACK
                                    tx_active <= 1'b1;
                                end else begin
                                    tx_bit       <= 1'b1; // Leave ACK recessive on CRC error
                                    err_rx_pulse <= 1'b1;
                                end
                            end
                        end
                    end

                    // ACK Slot (1 bit)
                    S_ACK_SLOT: begin
                        if (sample_point) begin
                            if (transmitting) begin
                                if (rx_sample == 1'b0 || loopback_en) begin
                                    tx_success_pulse <= 1'b1;
                                    if (loopback_en) begin
                                        rx_success_pulse <= 1'b1;
                                        rx_valid         <= 1'b1;
                                        rx_ide           <= tx_ide;
                                        rx_rtr           <= tx_rtr;
                                        rx_id            <= tx_id;
                                        rx_ext_id        <= tx_ext_id;
                                        rx_dlc           <= tx_dlc;
                                        rx_data          <= tx_data;
                                    end
                                end else begin
                                    ack_err_pulse <= 1'b1; // Rule 3 Exception 1 ACK error
                                end
                            end else begin
                                if (rx_crc_latch == crc_val) begin
                                    rx_success_pulse <= 1'b1;
                                    rx_valid         <= 1'b1;
                                    rx_ide           <= frame_ide;
                                end
                            end
                        end
                        if (bit_end) begin
                            // Bug 3 Fix: On ACK error, jump to S_ERROR_FLAG instead of continuing to ACK_DELIM
                            if (transmitting && rx_sample != 1'b0 && !loopback_en) begin
                                state       <= S_ERROR_FLAG;
                                bit_cnt     <= 6'd0;
                                stuff_en    <= 1'b0;
                                tx_active   <= 1'b1;
                                tx_bit      <= is_error_active ? 1'b0 : 1'b1;
                            end else begin
                                state     <= S_ACK_DELIM;
                                tx_bit    <= 1'b1;
                                tx_active <= 1'b0;
                            end
                        end
                    end

                    // ACK Delimiter (1 bit recessive)
                    S_ACK_DELIM: begin
                        if (sample_point) begin
                            // Form Error: ACK delimiter must be recessive
                            if (rx_sample == 1'b0 && !loopback_en) begin
                                if (transmitting) err_tx_pulse <= 1'b1;
                                else              err_rx_pulse <= 1'b1;
                                state       <= S_ERROR_FLAG;
                                bit_cnt     <= 6'd0;
                                stuff_en    <= 1'b0;
                                tx_active   <= 1'b1;
                                tx_bit      <= is_error_active ? 1'b0 : 1'b1;
                            end
                        end
                        if (bit_end && (state == S_ACK_DELIM)) begin
                            // Bug 3 Fix: Delayed CRC Error begins Error Flag after ACK Delimiter
                            if (!transmitting && (rx_crc_latch != crc_val)) begin
                                state       <= S_ERROR_FLAG;
                                bit_cnt     <= 6'd0;
                                stuff_en    <= 1'b0;
                                tx_active   <= 1'b1;
                                tx_bit      <= is_error_active ? 1'b0 : 1'b1;
                            end else begin
                                state   <= S_EOF;
                                bit_cnt <= 6'd6;
                                tx_bit  <= 1'b1;
                            end
                        end
                    end

                    // End of Frame (7 bits recessive)
                    S_EOF: begin
                        if (sample_point) begin
                            // Form Error: For RX, bits 1..6 must be recessive (bit 7 dominant is Overload/SOF);
                            // For TX, all 7 bits (including bit 7) must be recessive.
                            if (rx_sample == 1'b0 && (transmitting || bit_cnt > 6'd0) && !loopback_en) begin
                                if (transmitting) err_tx_pulse <= 1'b1;
                                else              err_rx_pulse <= 1'b1;
                                state              <= S_ERROR_FLAG;
                                bit_cnt            <= 6'd0;
                                stuff_en           <= 1'b0;
                                tx_active          <= 1'b1;
                                tx_bit             <= is_error_active ? 1'b0 : 1'b1;
                                crc_trailing_stuff <= 1'b0;
                            end
                        end
                        if (bit_end && (state == S_EOF)) begin
                            if (bit_cnt == 6'd0) begin
                                state   <= S_INTERMISSION;
                                bit_cnt <= 6'd2;
                            end else begin
                                bit_cnt <= bit_cnt - 6'd1;
                            end
                        end
                    end

                    // Intermission (3 bits recessive)
                    S_INTERMISSION: begin
                        if (sample_point && (bit_cnt > 6'd0) && (rx_sample == 1'b0) && !loopback_en) begin
                            // Protocol / Overload violation during first 2 bits of intermission
                            err_rx_pulse       <= 1'b1;
                            state              <= S_ERROR_FLAG;
                            bit_cnt            <= 6'd0;
                            stuff_en           <= 1'b0;
                            tx_active          <= 1'b1;
                            tx_bit             <= is_error_active ? 1'b0 : 1'b1;
                            crc_trailing_stuff <= 1'b0;
                        end else if (bit_end) begin
                            if (bit_cnt == 6'd0) begin
                                // Bug 4 Fix: Start queued tx_start upon reaching bus idle
                                if (tx_start || tx_pending) begin
                                    tx_pending      <= 1'b0;
                                    total_data_bits <= (tx_dlc > 4'd8 ? 6'd8 : {2'd0, tx_dlc}) * 6'd8;
                                    transmitting    <= 1'b1;
                                    tx_active       <= 1'b1;
                                    tx_bit          <= 1'b0;
                                    sync_req        <= 1'b1;
                                    crc_init        <= 1'b1;
                                    busy            <= 1'b1;
                                    state           <= S_SOF;
                                    stuff_en        <= 1'b1;
                                    stuff_reset     <= 1'b0;
                                    rx_id           <= 11'd0;
                                    rx_ext_id       <= 18'd0;
                                    rx_data         <= 64'd0;
                                    rx_rtr             <= 1'b0;
                                    srr_bit            <= 1'b0;
                                    frame_ide          <= 1'b0;
                                    crc_trailing_stuff <= 1'b0;
                                end else begin
                                    state <= S_IDLE;
                                    busy  <= 1'b0;
                                end
                            end else begin
                                bit_cnt <= bit_cnt - 6'd1;
                            end
                        end else if (bit_cnt == 6'd0 && (hard_sync_done || (sample_point && rx_sample == 1'b0))) begin
                            // Dominant bit on bit 3 of intermission: interpret as SOF
                            transmitting       <= 1'b0;
                            tx_active          <= 1'b0;
                            sync_req           <= 1'b0;
                            crc_init           <= 1'b1;
                            busy               <= 1'b1;
                            state              <= S_SOF;
                            stuff_en           <= 1'b1;
                            stuff_reset        <= 1'b0;
                            rx_id              <= 11'd0;
                            rx_ext_id          <= 18'd0;
                            rx_data            <= 64'd0;
                            rx_rtr             <= 1'b0;
                            srr_bit            <= 1'b0;
                            frame_ide          <= 1'b0;
                            crc_trailing_stuff <= 1'b0;
                        end
                    end

                    // Error Flag: 6 identical bits (Active: dominant 0, Passive: recessive 1)
                    S_ERROR_FLAG: begin
                        if (sample_point && !transmitting && is_error_active && (rx_sample == 1'b1)) begin
                            err_rx_severe_pulse <= 1'b1; // Rule 5: bit error sending active error flag (+8)
                        end
                        if (bit_end) begin
                            if (bit_cnt >= 6'd5) begin
                                state               <= S_ERROR_DELIM;
                                bit_cnt             <= 6'd7;
                                tx_bit              <= 1'b1;
                                tx_active           <= 1'b0;
                                delim_rec_seen      <= 1'b0;
                                delim_first_checked <= 1'b0;
                            end else begin
                                bit_cnt <= bit_cnt + 6'd1;
                            end
                        end
                    end

                    // Error Delimiter: 8 recessive bits
                    S_ERROR_DELIM: begin
                        stuff_reset <= 1'b1;
                        if (sample_point) begin
                            if (!delim_rec_seen) begin
                                if (rx_sample == 1'b1) begin
                                    delim_rec_seen <= 1'b1;
                                end else if (!transmitting && !delim_first_checked) begin
                                    err_rx_severe_pulse <= 1'b1; // Rule 2: dominant bit on 1st delimiter bit (+8)
                                    delim_first_checked <= 1'b1;
                                end
                            end else begin
                                // Dominant bit after delimiter was already recessive: restart Error Flag per Bosch Section 7.3.2
                                if (rx_sample == 1'b0 && !loopback_en) begin
                                    if (transmitting) err_tx_pulse <= 1'b1;
                                    else              err_rx_pulse <= 1'b1;
                                    state               <= S_ERROR_FLAG;
                                    bit_cnt             <= 6'd0;
                                    stuff_en            <= 1'b0;
                                    tx_active           <= 1'b1;
                                    tx_bit              <= is_error_active ? 1'b0 : 1'b1;
                                    crc_trailing_stuff  <= 1'b0;
                                    delim_rec_seen      <= 1'b0;
                                    delim_first_checked <= 1'b0;
                                end
                            end
                        end
                        if (bit_end && (state == S_ERROR_DELIM)) begin
                            if (!delim_rec_seen) begin
                                bit_cnt <= 6'd7; // hold at 7 until first recessive bit is sampled
                            end else if (bit_cnt == 6'd0) begin
                                state               <= S_INTERMISSION;
                                bit_cnt             <= 6'd2;
                                delim_rec_seen      <= 1'b0;
                                delim_first_checked <= 1'b0;
                                transmitting        <= 1'b0; // Ensure transmitting cleared
                            end else begin
                                bit_cnt <= bit_cnt - 6'd1;
                            end
                        end
                    end

                    default: state <= S_IDLE;
                endcase
                end
            end
        end
    end

endmodule
