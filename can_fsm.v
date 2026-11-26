`timescale 1ns / 1ps

module can_fsm (
    input  wire        clk,
    input  wire        rst_n,

    // Timing strobes from BTL
    input  wire        sample_point,
    input  wire        bit_end,
    input  wire        rx_sample,
    output wire        sync_req,
    output wire        bus_idle,

    // Bit stuffing interface
    input  wire        tx_bit_bus,
    input  wire        stuff_inserted,
    input  wire        tx_stuff_req,
    input  wire        rx_destuffed_valid,
    input  wire        stuff_error,
    input  wire        rx_expect_stuff,
    output wire        stuff_en,
    output wire        stuff_reset,

    // CRC-15 interface
    output wire        crc_init,
    output wire        crc_en,
    output wire        crc_bit_in,
    input  wire [14:0] crc_val,

    // Error handler interface
    input  wire        is_error_active,
    input  wire        is_error_passive,
    input  wire        is_bus_off,
    output wire        err_tx_pulse,
    output wire        ack_err_pulse,
    output wire        err_rx_pulse,
    output wire        err_rx_severe_pulse,
    output wire        tx_success_pulse,
    output wire        rx_success_pulse,

    // Host TX interface
    input  wire        tx_start,
    input  wire        loopback_en,
    input  wire        tx_ide,
    input  wire        tx_rtr,
    input  wire [10:0] tx_id,
    input  wire [17:0] tx_ext_id,
    input  wire [3:0]  tx_dlc,
    input  wire [63:0] tx_data,

    // Host RX interface
    output wire        rx_valid,
    output wire        rx_ide,
    output wire        rx_rtr,
    output wire [10:0] rx_id,
    output wire [17:0] rx_ext_id,
    output wire [3:0]  rx_dlc,
    output wire [63:0] rx_data,

    // Physical bitstream
    output wire        tx_bit,
    output wire        tx_active,
    output wire        busy
);

    localparam [4:0] S_IDLE           = 5'd0;
    localparam [4:0] S_SOF            = 5'd1;
    localparam [4:0] S_BASE_ID        = 5'd2;
    localparam [4:0] S_SRR_RTR        = 5'd3;
    localparam [4:0] S_IDE            = 5'd4;
    localparam [4:0] S_EXT_ID         = 5'd5;
    localparam [4:0] S_EXT_RTR        = 5'd6;
    localparam [4:0] S_R1             = 5'd7;
    localparam [4:0] S_R0             = 5'd8;
    localparam [4:0] S_DLC            = 5'd9;
    localparam [4:0] S_DATA           = 5'd10;
    localparam [4:0] S_CRC            = 5'd11;
    localparam [4:0] S_CRC_DELIM      = 5'd12;
    localparam [4:0] S_ACK_SLOT       = 5'd13;
    localparam [4:0] S_ACK_DELIM      = 5'd14;
    localparam [4:0] S_EOF            = 5'd15;
    localparam [4:0] S_INTERMISSION   = 5'd16;
    localparam [4:0] S_ERROR_FLAG     = 5'd17;
    localparam [4:0] S_ERROR_DELIM    = 5'd18;
    localparam [4:0] S_OVERLOAD_FLAG  = 5'd19;
    localparam [4:0] S_OVERLOAD_DELIM = 5'd20;
    localparam [4:0] S_SUSPEND        = 5'd21;
    localparam [4:0] S_BUS_OFF        = 5'd22;

    localparam [1:0] ERR_NONE         = 2'd0;
    localparam [1:0] ERR_TX           = 2'd1;
    localparam [1:0] ERR_RX           = 2'd2;
    localparam [1:0] ERR_ACK          = 2'd3;

    reg [4:0]  state;
    reg [5:0]  bit_cnt;
    reg [5:0]  data_bit_limit;
    reg        is_tx;
    reg        was_tx;
    reg        tx_pending;
    reg        tx_start_d;
    reg        crc_mismatch;
    reg        stuff_slot;
    reg        passive_pol;

    reg        sampled_this_bit;
    reg [4:0]  next_state_lat;
    reg [5:0]  next_bit_cnt_lat;
    reg [1:0]  err_trigger_lat;

    reg        rx_valid_r;
    reg        rx_ide_r;
    reg        rx_rtr_r;
    reg [10:0] rx_id_r;
    reg [17:0] rx_ext_id_r;
    reg [3:0]  rx_dlc_r;
    reg [63:0] rx_data_r;

    reg        err_tx_pulse_r;
    reg        ack_err_pulse_r;
    reg        err_rx_pulse_r;
    reg        err_rx_severe_pulse_r;
    reg        tx_success_pulse_r;
    reg        rx_success_pulse_r;

    reg        in_stuffed_state;
    reg        in_crc_state;
    reg        sof_on_bus;
    reg        tx_launching_sof;
    reg        err_trigger_now;
    reg        stuff_en_c;
    reg        stuff_reset_c;
    reg        crc_init_c;
    reg        crc_en_c;
    reg        crc_bit_in_c;
    reg        tx_bit_c;
    reg        tx_active_c;
    reg [3:0]  dlc_next;

    assign sync_req            = 1'b0;
    assign bus_idle            = (state == S_IDLE);
    assign busy                = (state != S_IDLE) && (state != S_BUS_OFF);

    assign stuff_en            = stuff_en_c;
    assign stuff_reset         = stuff_reset_c;
    assign crc_init            = crc_init_c;
    assign crc_en              = crc_en_c;
    assign crc_bit_in          = crc_bit_in_c;

    assign err_tx_pulse        = err_tx_pulse_r;
    assign ack_err_pulse       = ack_err_pulse_r;
    assign err_rx_pulse        = err_rx_pulse_r;
    assign err_rx_severe_pulse = err_rx_severe_pulse_r;
    assign tx_success_pulse    = tx_success_pulse_r;
    assign rx_success_pulse    = rx_success_pulse_r;

    assign rx_valid            = rx_valid_r;
    assign rx_ide              = rx_ide_r;
    assign rx_rtr              = rx_rtr_r;
    assign rx_id               = rx_id_r;
    assign rx_ext_id           = rx_ext_id_r;
    assign rx_dlc              = rx_dlc_r;
    assign rx_data             = rx_data_r;

    assign tx_bit              = tx_bit_c;
    assign tx_active           = tx_active_c;

    always @* begin
        in_stuffed_state = 1'b0;
        in_crc_state     = 1'b0;
        sof_on_bus       = 1'b0;
        tx_launching_sof = 1'b0;
        err_trigger_now  = 1'b0;
        stuff_en_c       = 1'b0;
        stuff_reset_c    = 1'b0;
        crc_init_c       = 1'b0;
        crc_en_c         = 1'b0;
        crc_bit_in_c     = rx_sample;
        tx_bit_c         = 1'b1;
        tx_active_c      = 1'b0;
        dlc_next         = {rx_dlc_r[2:0], rx_sample};

        case (state)
            S_SOF, S_BASE_ID, S_SRR_RTR, S_IDE,
            S_EXT_ID, S_EXT_RTR, S_R1, S_R0, S_DLC, S_DATA: begin
                in_stuffed_state = 1'b1;
                in_crc_state     = 1'b1;
            end
            S_CRC: begin
                in_stuffed_state = 1'b1;
                in_crc_state     = 1'b0;
            end
            default: begin
                in_stuffed_state = 1'b0;
                in_crc_state     = 1'b0;
            end
        endcase

        if (((state == S_IDLE) ||
             (state == S_INTERMISSION && bit_cnt == 6'd2) ||
             (state == S_SUSPEND)) && (rx_sample == 1'b0)) begin
            sof_on_bus = 1'b1;
        end

        if ((state == S_IDLE) &&
            (!sampled_this_bit || (next_state_lat == S_IDLE)) &&
            tx_pending && (rx_sample == 1'b1) && !is_bus_off) begin
            tx_launching_sof = 1'b1;
        end

        if ((err_trigger_lat != ERR_NONE) || (in_stuffed_state && stuff_error)) begin
            err_trigger_now = 1'b1;
        end

        if (!is_bus_off && !err_trigger_now) begin
            if (in_stuffed_state || sof_on_bus || (tx_launching_sof && bit_end)) begin
                stuff_en_c = 1'b1;
            end
        end

        case (state)
            S_EOF, S_ERROR_DELIM, S_OVERLOAD_DELIM, S_BUS_OFF: begin
                stuff_reset_c = 1'b1;
                crc_init_c    = 1'b1;
            end
            S_INTERMISSION, S_SUSPEND: begin
                if (!sof_on_bus) begin
                    stuff_reset_c = 1'b1;
                    crc_init_c    = 1'b1;
                end
            end
            S_IDLE: begin
                if (!sof_on_bus && !(tx_launching_sof && bit_end)) begin
                    stuff_reset_c = 1'b1;
                    crc_init_c    = 1'b1;
                end
            end
            default: begin
                stuff_reset_c = 1'b0;
                crc_init_c    = 1'b0;
            end
        endcase

        if (err_trigger_now || (sampled_this_bit && (next_state_lat == S_OVERLOAD_FLAG))) begin
            stuff_reset_c = 1'b0;
        end

        if (sample_point && !is_bus_off) begin
            if (sof_on_bus) begin
                crc_en_c     = 1'b1;
                crc_bit_in_c = 1'b0;
            end else if (in_crc_state && !stuff_slot) begin
                crc_en_c     = 1'b1;
                crc_bit_in_c = rx_sample;
            end
        end

        if (is_bus_off) begin
            tx_active_c = 1'b0;
        end else if (state == S_ERROR_FLAG) begin
            tx_active_c = is_error_active;
        end else if (state == S_OVERLOAD_FLAG) begin
            tx_active_c = 1'b1;
        end else if (state == S_ACK_SLOT && !is_tx && !crc_mismatch) begin
            tx_active_c = 1'b1;
        end else if (is_tx && in_stuffed_state) begin
            tx_active_c = 1'b1;
        end

        if (is_bus_off) begin
            tx_bit_c = 1'b1;
        end else if (err_trigger_now) begin
            tx_bit_c = is_error_active ? 1'b0 : 1'b1;
        end else if (tx_launching_sof) begin
            tx_bit_c = 1'b0;
        end else if (sampled_this_bit) begin
            if (next_state_lat == S_ERROR_FLAG) begin
                tx_bit_c = is_error_active ? 1'b0 : 1'b1;
            end else if (next_state_lat == S_OVERLOAD_FLAG) begin
                tx_bit_c = 1'b0;
            end else if (next_state_lat == S_ACK_SLOT && !is_tx && !crc_mismatch) begin
                tx_bit_c = 1'b0;
            end else if (is_tx) begin
                case (next_state_lat)
                    S_SOF:     tx_bit_c = 1'b0;
                    S_BASE_ID: tx_bit_c = tx_id[4'd10 - next_bit_cnt_lat[3:0]];
                    S_SRR_RTR: tx_bit_c = tx_ide ? 1'b1 : tx_rtr;
                    S_IDE:     tx_bit_c = tx_ide;
                    S_EXT_ID:  tx_bit_c = tx_ext_id[5'd17 - next_bit_cnt_lat[4:0]];
                    S_EXT_RTR: tx_bit_c = tx_rtr;
                    S_R1:      tx_bit_c = 1'b0;
                    S_R0:      tx_bit_c = 1'b0;
                    S_DLC:     tx_bit_c = tx_dlc[2'd3 - next_bit_cnt_lat[1:0]];
                    S_DATA:    tx_bit_c = tx_data[6'd63 - next_bit_cnt_lat];
                    S_CRC:     tx_bit_c = crc_val[4'd14 - next_bit_cnt_lat[3:0]];
                    default:   tx_bit_c = 1'b1;
                endcase
            end
        end
    end

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state                 <= S_IDLE;
            bit_cnt               <= 6'd0;
            data_bit_limit        <= 6'd0;
            is_tx                 <= 1'b0;
            was_tx                <= 1'b0;
            tx_pending            <= 1'b0;
            tx_start_d            <= 1'b0;
            crc_mismatch          <= 1'b0;
            stuff_slot            <= 1'b0;
            passive_pol           <= 1'b1;
            sampled_this_bit      <= 1'b0;
            next_state_lat        <= S_IDLE;
            next_bit_cnt_lat      <= 6'd0;
            err_trigger_lat       <= ERR_NONE;
            rx_valid_r            <= 1'b0;
            rx_ide_r              <= 1'b0;
            rx_rtr_r              <= 1'b0;
            rx_id_r               <= 11'd0;
            rx_ext_id_r           <= 18'd0;
            rx_dlc_r              <= 4'd0;
            rx_data_r             <= 64'd0;
            err_tx_pulse_r        <= 1'b0;
            ack_err_pulse_r       <= 1'b0;
            err_rx_pulse_r        <= 1'b0;
            err_rx_severe_pulse_r <= 1'b0;
            tx_success_pulse_r    <= 1'b0;
            rx_success_pulse_r    <= 1'b0;
        end else begin
            rx_valid_r            <= 1'b0;
            err_tx_pulse_r        <= 1'b0;
            ack_err_pulse_r       <= 1'b0;
            err_rx_pulse_r        <= 1'b0;
            err_rx_severe_pulse_r <= 1'b0;
            tx_success_pulse_r    <= 1'b0;
            rx_success_pulse_r    <= 1'b0;
            tx_start_d            <= tx_start;

            if (tx_start && !tx_start_d && !is_bus_off) begin
                tx_pending <= 1'b1;
            end

            if (is_bus_off) begin
                state            <= S_BUS_OFF;
                bit_cnt          <= 6'd0;
                is_tx            <= 1'b0;
                was_tx           <= 1'b0;
                tx_pending       <= 1'b0;
                stuff_slot       <= 1'b0;
                sampled_this_bit <= 1'b0;
                err_trigger_lat  <= ERR_NONE;
            end else if (state == S_BUS_OFF) begin
                state            <= S_IDLE;
                bit_cnt          <= 6'd0;
                stuff_slot       <= 1'b0;
                sampled_this_bit <= 1'b0;
                err_trigger_lat  <= ERR_NONE;
            end else begin
                if (in_stuffed_state && stuff_error && (err_trigger_lat == ERR_NONE)) begin
                    err_trigger_lat <= is_tx ? ERR_TX : ERR_RX;
                end

                if (sample_point) begin
                    sampled_this_bit <= 1'b1;

                    if (stuff_slot) begin
                        if (is_tx && (tx_bit_bus != rx_sample)) begin
                            err_trigger_lat <= ERR_TX;
                        end
                    end else begin
                        next_state_lat   <= state;
                        next_bit_cnt_lat <= bit_cnt;

                        case (state)
                            S_IDLE: begin
                                if (rx_sample == 1'b0) begin
                                    next_state_lat   <= S_BASE_ID;
                                    next_bit_cnt_lat <= 6'd0;
                                    is_tx            <= 1'b0;
                                    was_tx           <= 1'b0;
                                    crc_mismatch     <= 1'b0;
                                    rx_rtr_r         <= 1'b0;
                                    rx_ext_id_r      <= 18'd0;
                                    rx_data_r        <= 64'd0;
                                end
                            end

                            S_SOF: begin
                                if (is_tx && rx_sample != 1'b0) begin
                                    err_trigger_lat <= ERR_TX;
                                end else begin
                                    next_state_lat   <= S_BASE_ID;
                                    next_bit_cnt_lat <= 6'd0;
                                end
                            end

                            S_BASE_ID: begin
                                if (is_tx && tx_bit_bus == 1'b0 && rx_sample == 1'b1) begin
                                    err_trigger_lat <= ERR_TX;
                                end else begin
                                    if (is_tx && tx_bit_bus == 1'b1 && rx_sample == 1'b0) begin
                                        is_tx  <= 1'b0;
                                        was_tx <= 1'b0;
                                    end
                                    rx_id_r <= {rx_id_r[9:0], rx_sample};
                                    if (bit_cnt == 6'd10) begin
                                        next_state_lat   <= S_SRR_RTR;
                                        next_bit_cnt_lat <= 6'd0;
                                    end else begin
                                        next_state_lat   <= S_BASE_ID;
                                        next_bit_cnt_lat <= bit_cnt + 6'd1;
                                    end
                                end
                            end

                            S_SRR_RTR: begin
                                if (is_tx && tx_bit_bus == 1'b0 && rx_sample == 1'b1) begin
                                    err_trigger_lat <= ERR_TX;
                                end else begin
                                    if (is_tx && tx_bit_bus == 1'b1 && rx_sample == 1'b0) begin
                                        is_tx  <= 1'b0;
                                        was_tx <= 1'b0;
                                    end
                                    rx_rtr_r         <= rx_sample;
                                    next_state_lat   <= S_IDE;
                                    next_bit_cnt_lat <= 6'd0;
                                end
                            end

                            S_IDE: begin
                                if (is_tx && tx_bit_bus == 1'b0 && rx_sample == 1'b1) begin
                                    err_trigger_lat <= ERR_TX;
                                end else begin
                                    if (is_tx && tx_bit_bus == 1'b1 && rx_sample == 1'b0) begin
                                        is_tx  <= 1'b0;
                                        was_tx <= 1'b0;
                                    end
                                    rx_ide_r         <= rx_sample;
                                    next_bit_cnt_lat <= 6'd0;
                                    if (rx_sample == 1'b1) begin
                                        next_state_lat <= S_EXT_ID;
                                    end else begin
                                        rx_ext_id_r    <= 18'd0;
                                        next_state_lat <= S_R0;
                                    end
                                end
                            end

                            S_EXT_ID: begin
                                if (is_tx && tx_bit_bus == 1'b0 && rx_sample == 1'b1) begin
                                    err_trigger_lat <= ERR_TX;
                                end else begin
                                    if (is_tx && tx_bit_bus == 1'b1 && rx_sample == 1'b0) begin
                                        is_tx  <= 1'b0;
                                        was_tx <= 1'b0;
                                    end
                                    rx_ext_id_r <= {rx_ext_id_r[16:0], rx_sample};
                                    if (bit_cnt == 6'd17) begin
                                        next_state_lat   <= S_EXT_RTR;
                                        next_bit_cnt_lat <= 6'd0;
                                    end else begin
                                        next_state_lat   <= S_EXT_ID;
                                        next_bit_cnt_lat <= bit_cnt + 6'd1;
                                    end
                                end
                            end

                            S_EXT_RTR: begin
                                if (is_tx && tx_bit_bus == 1'b0 && rx_sample == 1'b1) begin
                                    err_trigger_lat <= ERR_TX;
                                end else begin
                                    if (is_tx && tx_bit_bus == 1'b1 && rx_sample == 1'b0) begin
                                        is_tx  <= 1'b0;
                                        was_tx <= 1'b0;
                                    end
                                    rx_rtr_r         <= rx_sample;
                                    next_state_lat   <= S_R1;
                                    next_bit_cnt_lat <= 6'd0;
                                end
                            end

                            S_R1: begin
                                if (is_tx && tx_bit_bus != rx_sample) begin
                                    err_trigger_lat <= ERR_TX;
                                end else begin
                                    next_state_lat   <= S_R0;
                                    next_bit_cnt_lat <= 6'd0;
                                end
                            end

                            S_R0: begin
                                if (is_tx && tx_bit_bus != rx_sample) begin
                                    err_trigger_lat <= ERR_TX;
                                end else begin
                                    next_state_lat   <= S_DLC;
                                    next_bit_cnt_lat <= 6'd0;
                                end
                            end

                            S_DLC: begin
                                if (is_tx && tx_bit_bus != rx_sample) begin
                                    err_trigger_lat <= ERR_TX;
                                end else begin
                                    rx_dlc_r <= dlc_next;
                                    if (bit_cnt == 6'd3) begin
                                        next_bit_cnt_lat <= 6'd0;
                                        if (rx_rtr_r || (dlc_next == 4'd0)) begin
                                            next_state_lat <= S_CRC;
                                        end else begin
                                            if (dlc_next >= 4'd8) begin
                                                data_bit_limit <= 6'd63;
                                            end else begin
                                                data_bit_limit <= {dlc_next[2:0], 3'b000} - 6'd1;
                                            end
                                            next_state_lat <= S_DATA;
                                        end
                                    end else begin
                                        next_state_lat   <= S_DLC;
                                        next_bit_cnt_lat <= bit_cnt + 6'd1;
                                    end
                                end
                            end

                            S_DATA: begin
                                if (is_tx && tx_bit_bus != rx_sample) begin
                                    err_trigger_lat <= ERR_TX;
                                end else begin
                                    rx_data_r[6'd63 - bit_cnt] <= rx_sample;
                                    if (bit_cnt == data_bit_limit) begin
                                        next_state_lat   <= S_CRC;
                                        next_bit_cnt_lat <= 6'd0;
                                    end else begin
                                        next_state_lat   <= S_DATA;
                                        next_bit_cnt_lat <= bit_cnt + 6'd1;
                                    end
                                end
                            end

                            S_CRC: begin
                                if (is_tx && tx_bit_bus != rx_sample) begin
                                    err_trigger_lat <= ERR_TX;
                                end else begin
                                    if (!is_tx && (rx_sample != crc_val[4'd14 - bit_cnt[3:0]])) begin
                                        crc_mismatch <= 1'b1;
                                    end
                                    if (bit_cnt == 6'd14) begin
                                        next_state_lat   <= S_CRC_DELIM;
                                        next_bit_cnt_lat <= 6'd0;
                                    end else begin
                                        next_state_lat   <= S_CRC;
                                        next_bit_cnt_lat <= bit_cnt + 6'd1;
                                    end
                                end
                            end

                            S_CRC_DELIM: begin
                                if (rx_sample == 1'b0) begin
                                    err_trigger_lat <= is_tx ? ERR_TX : ERR_RX;
                                end else begin
                                    next_state_lat   <= S_ACK_SLOT;
                                    next_bit_cnt_lat <= 6'd0;
                                end
                            end

                            S_ACK_SLOT: begin
                                if (is_tx && rx_sample == 1'b1 && !loopback_en) begin
                                    err_trigger_lat <= ERR_ACK;
                                end else begin
                                    next_state_lat   <= S_ACK_DELIM;
                                    next_bit_cnt_lat <= 6'd0;
                                end
                            end

                            S_ACK_DELIM: begin
                                if (rx_sample == 1'b0) begin
                                    err_trigger_lat <= is_tx ? ERR_TX : ERR_RX;
                                end else if (!is_tx && crc_mismatch) begin
                                    err_trigger_lat <= ERR_RX;
                                end else begin
                                    next_state_lat   <= S_EOF;
                                    next_bit_cnt_lat <= 6'd0;
                                end
                            end

                            S_EOF: begin
                                if (is_tx) begin
                                    if (rx_sample == 1'b0) begin
                                        err_trigger_lat <= ERR_TX;
                                    end else if (bit_cnt == 6'd6) begin
                                        tx_success_pulse_r <= 1'b1;
                                        tx_pending         <= 1'b0;
                                        if (loopback_en && !crc_mismatch) begin
                                            rx_valid_r <= 1'b1;
                                        end
                                        next_state_lat   <= S_INTERMISSION;
                                        next_bit_cnt_lat <= 6'd0;
                                    end else begin
                                        next_state_lat   <= S_EOF;
                                        next_bit_cnt_lat <= bit_cnt + 6'd1;
                                    end
                                end else begin
                                    if (bit_cnt < 6'd6) begin
                                        if (rx_sample == 1'b0) begin
                                            err_trigger_lat <= ERR_RX;
                                        end else begin
                                            if (bit_cnt == 6'd5) begin
                                                rx_valid_r         <= 1'b1;
                                                rx_success_pulse_r <= 1'b1;
                                            end
                                            next_state_lat   <= S_EOF;
                                            next_bit_cnt_lat <= bit_cnt + 6'd1;
                                        end
                                    end else begin
                                        next_state_lat   <= S_INTERMISSION;
                                        next_bit_cnt_lat <= 6'd0;
                                    end
                                end
                            end

                            S_INTERMISSION: begin
                                if (bit_cnt < 6'd2) begin
                                    if (rx_sample == 1'b0) begin
                                        next_state_lat   <= S_OVERLOAD_FLAG;
                                        next_bit_cnt_lat <= 6'd0;
                                    end else begin
                                        next_state_lat   <= S_INTERMISSION;
                                        next_bit_cnt_lat <= bit_cnt + 6'd1;
                                    end
                                end else begin
                                    if (rx_sample == 1'b0) begin
                                        next_state_lat   <= S_BASE_ID;
                                        next_bit_cnt_lat <= 6'd0;
                                        is_tx            <= 1'b0;
                                        was_tx           <= 1'b0;
                                        crc_mismatch     <= 1'b0;
                                        rx_rtr_r         <= 1'b0;
                                        rx_ext_id_r      <= 18'd0;
                                        rx_data_r        <= 64'd0;
                                    end else if (was_tx && is_error_passive) begin
                                        next_state_lat   <= S_SUSPEND;
                                        next_bit_cnt_lat <= 6'd0;
                                    end else begin
                                        next_state_lat   <= S_IDLE;
                                        next_bit_cnt_lat <= 6'd0;
                                    end
                                end
                            end

                            S_ERROR_FLAG: begin
                                if (is_error_active) begin
                                    if (bit_cnt == 6'd5) begin
                                        next_state_lat   <= S_ERROR_DELIM;
                                        next_bit_cnt_lat <= 6'd0;
                                    end else begin
                                        next_state_lat   <= S_ERROR_FLAG;
                                        next_bit_cnt_lat <= bit_cnt + 6'd1;
                                    end
                                end else begin
                                    if (bit_cnt == 6'd0) begin
                                        passive_pol      <= rx_sample;
                                        next_state_lat   <= S_ERROR_FLAG;
                                        next_bit_cnt_lat <= 6'd1;
                                    end else if (rx_sample == passive_pol) begin
                                        if (bit_cnt == 6'd5) begin
                                            next_state_lat   <= S_ERROR_DELIM;
                                            next_bit_cnt_lat <= 6'd0;
                                        end else begin
                                            next_state_lat   <= S_ERROR_FLAG;
                                            next_bit_cnt_lat <= bit_cnt + 6'd1;
                                        end
                                    end else begin
                                        passive_pol      <= rx_sample;
                                        next_state_lat   <= S_ERROR_FLAG;
                                        next_bit_cnt_lat <= 6'd1;
                                    end
                                end
                            end

                            S_ERROR_DELIM: begin
                                if (rx_sample == 1'b0) begin
                                    if (bit_cnt == 6'd0) begin
                                        next_state_lat   <= S_ERROR_DELIM;
                                        next_bit_cnt_lat <= 6'd0;
                                    end else begin
                                        next_state_lat   <= S_OVERLOAD_FLAG;
                                        next_bit_cnt_lat <= 6'd0;
                                    end
                                end else if (bit_cnt == 6'd7) begin
                                    next_state_lat   <= S_INTERMISSION;
                                    next_bit_cnt_lat <= 6'd0;
                                end else begin
                                    next_state_lat   <= S_ERROR_DELIM;
                                    next_bit_cnt_lat <= bit_cnt + 6'd1;
                                end
                            end

                            S_OVERLOAD_FLAG: begin
                                if (bit_cnt == 6'd5) begin
                                    next_state_lat   <= S_OVERLOAD_DELIM;
                                    next_bit_cnt_lat <= 6'd0;
                                end else begin
                                    next_state_lat   <= S_OVERLOAD_FLAG;
                                    next_bit_cnt_lat <= bit_cnt + 6'd1;
                                end
                            end

                            S_OVERLOAD_DELIM: begin
                                if (rx_sample == 1'b0) begin
                                    if (bit_cnt == 6'd0) begin
                                        next_state_lat   <= S_OVERLOAD_DELIM;
                                        next_bit_cnt_lat <= 6'd0;
                                    end else begin
                                        next_state_lat   <= S_OVERLOAD_FLAG;
                                        next_bit_cnt_lat <= 6'd0;
                                    end
                                end else if (bit_cnt == 6'd7) begin
                                    next_state_lat   <= S_INTERMISSION;
                                    next_bit_cnt_lat <= 6'd0;
                                end else begin
                                    next_state_lat   <= S_OVERLOAD_DELIM;
                                    next_bit_cnt_lat <= bit_cnt + 6'd1;
                                end
                            end

                            S_SUSPEND: begin
                                if (rx_sample == 1'b0) begin
                                    next_state_lat   <= S_BASE_ID;
                                    next_bit_cnt_lat <= 6'd0;
                                    is_tx            <= 1'b0;
                                    was_tx           <= 1'b0;
                                    crc_mismatch     <= 1'b0;
                                    rx_rtr_r         <= 1'b0;
                                    rx_ext_id_r      <= 18'd0;
                                    rx_data_r        <= 64'd0;
                                end else if (bit_cnt == 6'd7) begin
                                    next_state_lat   <= S_IDLE;
                                    next_bit_cnt_lat <= 6'd0;
                                end else begin
                                    next_state_lat   <= S_SUSPEND;
                                    next_bit_cnt_lat <= bit_cnt + 6'd1;
                                end
                            end

                            default: begin
                                next_state_lat   <= S_IDLE;
                                next_bit_cnt_lat <= 6'd0;
                            end
                        endcase
                    end
                end

                if (bit_end) begin
                    sampled_this_bit <= 1'b0;
                    err_trigger_lat  <= ERR_NONE;

                    if (err_trigger_now) begin
                        state      <= S_ERROR_FLAG;
                        bit_cnt    <= 6'd0;
                        is_tx      <= 1'b0;
                        was_tx     <= 1'b0;
                        stuff_slot <= 1'b0;
                        if (err_trigger_lat == ERR_ACK) begin
                            ack_err_pulse_r <= 1'b1;
                        end else if ((err_trigger_lat == ERR_TX) || (err_trigger_lat == ERR_NONE && is_tx)) begin
                            err_tx_pulse_r <= 1'b1;
                        end else begin
                            err_rx_pulse_r <= 1'b1;
                        end
                    end else if (tx_launching_sof) begin
                        state        <= S_SOF;
                        bit_cnt      <= 6'd0;
                        is_tx        <= 1'b1;
                        was_tx       <= 1'b1;
                        crc_mismatch <= 1'b0;
                        stuff_slot   <= 1'b0;
                        rx_rtr_r     <= 1'b0;
                        rx_ext_id_r  <= 18'd0;
                        rx_data_r    <= 64'd0;
                    end else if (sampled_this_bit) begin
                        if (!stuff_slot && in_stuffed_state &&
                            ((is_tx && tx_stuff_req) || (!is_tx && rx_expect_stuff))) begin
                            stuff_slot <= 1'b1;
                        end else begin
                            stuff_slot <= 1'b0;
                            state      <= next_state_lat;
                            bit_cnt    <= next_bit_cnt_lat;
                            if (next_state_lat == S_IDLE || next_state_lat == S_OVERLOAD_FLAG) begin
                                is_tx  <= 1'b0;
                                was_tx <= 1'b0;
                            end
                        end
                    end
                end
            end
        end
    end

endmodule