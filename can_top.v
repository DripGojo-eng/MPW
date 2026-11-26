`timescale 1ns / 1ps

module can_top (
    // Clock & reset
    input  wire       clk,
    input  wire       rst_n,

    // Physical CAN bus interface
    input  wire       can_rx,
    output wire       can_tx,

    // Host 32-register interface
    input  wire       cs_n,
    input  wire       we_n,
    input  wire       oe_n,
    input  wire [4:0] addr,
    input  wire [7:0] din,
    output wire [7:0] dout,
    output wire       irq,

    // Status pins
    output wire       status_busy,
    output wire       status_err,
    output wire       bus_off,

    // Silicon characterization tap
    input  wire       osc_en,
    output wire       osc_out
);

    // Register bank <-> core wires
    wire        reg_cs_n;
    wire [7:0]  cfg_brp;
    wire [3:0]  cfg_prop_seg;
    wire [3:0]  cfg_phase_seg1;
    wire [3:0]  cfg_phase_seg2;
    wire [1:0]  cfg_sjw;
    wire        loopback_en;
    wire        bus_off_recover;
    wire [10:0] cfg_acr;
    wire [10:0] cfg_amr;

    wire        tx_start;
    wire        tx_ide;
    wire        tx_rtr;
    wire [10:0] tx_id;
    wire [17:0] tx_ext_id;
    wire [3:0]  tx_dlc;
    wire [63:0] tx_data;

    // BTL wires
    wire        btl_can_rx;
    wire        tq_pulse;
    wire        sample_point;
    wire        bit_end;
    wire        rx_sample;
    wire        hard_sync_done;
    wire        sync_req;
    wire        bus_idle;

    // Bit stuffer wires
    wire        stuff_reset;
    wire        stuff_en;
    wire        fsm_tx_bit;
    wire        stuffer_tx_bit;
    wire        stuff_inserted;
    wire        tx_stuff_req;
    wire        rx_destuffed_valid;
    wire        stuff_error;
    wire        rx_expect_stuff;
    wire        rx_stuff_bit;

    // CRC-15 wires
    wire        crc_init;
    wire        crc_en;
    wire        crc_bit_in;
    wire [14:0] crc_val;

    // Error handler wires
    wire        err_tx_pulse;
    wire        ack_err_pulse;
    wire        err_rx_pulse;
    wire        err_rx_severe_pulse;
    wire        tx_success_pulse;
    wire        rx_success_pulse;
    wire [7:0]  tec;
    wire [7:0]  rec;
    wire        is_error_active;
    wire        is_error_passive;
    wire        is_bus_off;

    // FSM RX & status wires
    wire        fsm_rx_valid;
    wire        fsm_rx_ide;
    wire        fsm_rx_rtr;
    wire [10:0] fsm_rx_id;
    wire [17:0] fsm_rx_ext_id;
    wire [3:0]  fsm_rx_dlc;
    wire [63:0] fsm_rx_data;
    wire        fsm_tx_active;
    wire        fsm_busy;

    // Internal bus & acceptance filter
    wire        can_tx_int;
    wire        id_match;
    wire        rx_valid_filtered;

    // RX holding registers (protect unread frame from subsequent bus traffic)
    reg         rx_buf_ide;
    reg         rx_buf_rtr;
    reg [10:0]  rx_buf_id;
    reg [17:0]  rx_buf_ext_id;
    reg [3:0]   rx_buf_dlc;
    reg [63:0]  rx_buf_data;

    assign reg_cs_n          = cs_n | addr[4] | addr[3];
    assign can_tx_int        = (is_bus_off || !fsm_tx_active) ? 1'b1 : stuffer_tx_bit;
    assign can_tx            = loopback_en ? 1'b1 : can_tx_int;
    assign btl_can_rx        = loopback_en ? can_tx_int : can_rx;

    assign id_match          = (((fsm_rx_id ^ cfg_acr) & (~cfg_amr)) == 11'd0);
    assign rx_valid_filtered = fsm_rx_valid && id_match;

    assign status_busy       = fsm_busy;
    assign status_err        = is_error_passive | is_bus_off;
    assign bus_off           = is_bus_off;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            rx_buf_ide    <= 1'b0;
            rx_buf_rtr    <= 1'b0;
            rx_buf_id     <= 11'd0;
            rx_buf_ext_id <= 18'd0;
            rx_buf_dlc    <= 4'd0;
            rx_buf_data   <= 64'd0;
        end else if (rx_valid_filtered) begin
            rx_buf_ide    <= fsm_rx_ide;
            rx_buf_rtr    <= fsm_rx_rtr;
            rx_buf_id     <= fsm_rx_id;
            rx_buf_ext_id <= fsm_rx_ext_id;
            rx_buf_dlc    <= fsm_rx_dlc;
            rx_buf_data   <= fsm_rx_data;
        end
    end

    can_reg_bank u_reg_bank (
        .clk              (clk),
        .rst_n            (rst_n),
        .cs_n             (reg_cs_n),
        .we_n             (we_n),
        .oe_n             (oe_n),
        .addr             (addr[2:0]),
        .din              (din),
        .dout             (dout),
        .irq              (irq),
        .cfg_brp          (cfg_brp),
        .cfg_prop_seg     (cfg_prop_seg),
        .cfg_phase_seg1   (cfg_phase_seg1),
        .cfg_phase_seg2   (cfg_phase_seg2),
        .cfg_sjw          (cfg_sjw),
        .loopback_en      (loopback_en),
        .bus_off_recover  (bus_off_recover),
        .cfg_acr          (cfg_acr),
        .cfg_amr          (cfg_amr),
        .tx_start         (tx_start),
        .tx_ide           (tx_ide),
        .tx_rtr           (tx_rtr),
        .tx_id            (tx_id),
        .tx_ext_id        (tx_ext_id),
        .tx_dlc           (tx_dlc),
        .tx_data          (tx_data),
        .can_busy         (fsm_busy),
        .rx_valid         (rx_valid_filtered),
        .rx_ide           (rx_buf_ide),
        .rx_rtr           (rx_buf_rtr),
        .rx_id            (rx_buf_id),
        .rx_ext_id        (rx_buf_ext_id),
        .rx_dlc           (rx_buf_dlc),
        .rx_data          (rx_buf_data),
        .can_tec          (tec),
        .can_rec          (rec),
        .is_error_passive (is_error_passive),
        .is_bus_off       (is_bus_off),
        .tx_success_pulse (tx_success_pulse)
    );

    can_btl u_btl (
        .clk            (clk),
        .rst_n          (rst_n),
        .can_rx         (btl_can_rx),
        .brp            (cfg_brp),
        .prop_seg       (cfg_prop_seg),
        .phase_seg1     (cfg_phase_seg1),
        .phase_seg2     (cfg_phase_seg2),
        .sjw            (cfg_sjw),
        .sync_req       (sync_req),
        .bus_idle       (bus_idle),
        .tx_bit_out     (can_tx_int),
        .tq_pulse       (tq_pulse),
        .sample_point   (sample_point),
        .bit_end        (bit_end),
        .rx_sample      (rx_sample),
        .hard_sync_done (hard_sync_done)
    );

    can_bit_stuff u_bit_stuff (
        .clk                (clk),
        .rst_n              (rst_n),
        .stuff_reset        (stuff_reset),
        .stuff_en           (stuff_en),
        .tx_bit_in          (fsm_tx_bit),
        .tx_advance         (bit_end),
        .tx_bit_out         (stuffer_tx_bit),
        .stuff_inserted     (stuff_inserted),
        .tx_stuff_req       (tx_stuff_req),
        .rx_sample_pulse    (sample_point),
        .rx_bit_in          (rx_sample),
        .rx_destuffed_valid (rx_destuffed_valid),
        .stuff_error        (stuff_error),
        .rx_expect_stuff    (rx_expect_stuff),
        .rx_stuff_bit       (rx_stuff_bit)
    );

    can_crc15 u_crc15 (
        .clk      (clk),
        .rst_n    (rst_n),
        .crc_init (crc_init),
        .crc_en   (crc_en),
        .bit_in   (crc_bit_in),
        .crc_out  (crc_val)
    );

    can_error u_error (
        .clk                 (clk),
        .rst_n               (rst_n),
        .sample_point        (sample_point),
        .rx_sample           (rx_sample),
        .err_tx_pulse        (err_tx_pulse),
        .ack_err_pulse       (ack_err_pulse),
        .err_rx_pulse        (err_rx_pulse),
        .err_rx_severe_pulse (err_rx_severe_pulse),
        .tx_success_pulse    (tx_success_pulse),
        .rx_success_pulse    (rx_success_pulse),
        .bus_off_recover     (bus_off_recover),
        .tec                 (tec),
        .rec                 (rec),
        .is_error_active     (is_error_active),
        .is_error_passive    (is_error_passive),
        .is_bus_off          (is_bus_off)
    );

    can_fsm u_fsm (
        .clk                 (clk),
        .rst_n               (rst_n),
        .sample_point        (sample_point),
        .bit_end             (bit_end),
        .rx_sample           (rx_sample),
        .sync_req            (sync_req),
        .bus_idle            (bus_idle),
        .tx_bit_bus          (can_tx_int),
        .stuff_inserted      (stuff_inserted),
        .tx_stuff_req        (tx_stuff_req),
        .rx_destuffed_valid  (rx_destuffed_valid),
        .stuff_error         (stuff_error),
        .rx_expect_stuff     (rx_expect_stuff),
        .stuff_en            (stuff_en),
        .stuff_reset         (stuff_reset),
        .crc_init            (crc_init),
        .crc_en              (crc_en),
        .crc_bit_in          (crc_bit_in),
        .crc_val             (crc_val),
        .is_error_active     (is_error_active),
        .is_error_passive    (is_error_passive),
        .is_bus_off          (is_bus_off),
        .err_tx_pulse        (err_tx_pulse),
        .ack_err_pulse       (ack_err_pulse),
        .err_rx_pulse        (err_rx_pulse),
        .err_rx_severe_pulse (err_rx_severe_pulse),
        .tx_success_pulse    (tx_success_pulse),
        .rx_success_pulse    (rx_success_pulse),
        .tx_start            (tx_start),
        .loopback_en         (loopback_en),
        .tx_ide              (tx_ide),
        .tx_rtr              (tx_rtr),
        .tx_id               (tx_id),
        .tx_ext_id           (tx_ext_id),
        .tx_dlc              (tx_dlc),
        .tx_data             (tx_data),
        .rx_valid            (fsm_rx_valid),
        .rx_ide              (fsm_rx_ide),
        .rx_rtr              (fsm_rx_rtr),
        .rx_id               (fsm_rx_id),
        .rx_ext_id           (fsm_rx_ext_id),
        .rx_dlc              (fsm_rx_dlc),
        .rx_data             (fsm_rx_data),
        .tx_bit              (fsm_tx_bit),
        .tx_active           (fsm_tx_active),
        .busy                (fsm_busy)
    );

    ring_oscillator u_ring_osc (
        .osc_en  (osc_en),
        .osc_out (osc_out)
    );

endmodule