`timescale 1ns / 1ps

module can_top (
    input  wire        clk,
    input  wire        rst_n,

    // Physical CAN bus
    input  wire        can_rx,
    output wire        can_tx,

    // Host register interface
    input  wire        cs_n,
    input  wire        we_n,
    input  wire        oe_n,
    input  wire [2:0]  addr,
    input  wire [7:0]  din,
    output wire [7:0]  dout,
    output wire        irq,

    // Status pins
    output wire        status_busy,
    output wire        status_err,
    output wire        bus_off,

    // Ring oscillator speed tap
    input  wire        osc_en,
    output wire        osc_out
);

    // Internal wires

    // BTL config
    wire [7:0]  cfg_brp;
    wire [3:0]  cfg_prop_seg;
    wire [3:0]  cfg_phase_seg1;
    wire [3:0]  cfg_phase_seg2;
    wire [1:0]  cfg_sjw;
    wire        loopback_en;
    wire        bus_off_recover;

    // Acceptance filter config
    wire [10:0] cfg_acr;
    wire [10:0] cfg_amr;

    // TX from reg bank
    wire        can_tx_start;
    wire        can_tx_ide;
    wire        can_tx_rtr;
    wire [10:0] can_tx_id;
    wire [17:0] can_tx_ext_id;
    wire [3:0]  can_tx_dlc;
    wire [63:0] can_tx_data;

    // RX from FSM (raw, pre-filter)
    wire        fsm_rx_valid;
    wire        fsm_rx_ide;
    wire        fsm_rx_rtr;
    wire [10:0] fsm_rx_id;
    wire [17:0] fsm_rx_ext_id;
    wire [3:0]  fsm_rx_dlc;
    wire [63:0] fsm_rx_data;

    // Error / status
    wire [7:0]  can_tec;
    wire [7:0]  can_rec;
    wire        can_is_bus_off;
    wire        is_error_active;
    wire        is_error_passive;

    // BTL outputs
    wire        sample_point;
    wire        bit_end;
    wire        rx_sample;
    wire        hard_sync_done;

    // Inter-module wires
    wire        fsm_sync_req;
    wire        fsm_bus_idle;
    wire        fsm_tx_bit;
    wire        fsm_tx_active;
    wire        stuffed_tx_bit;
    wire        stuff_inserted;
    wire        tx_stuff_req;
    wire        rx_expect_stuff;
    wire        rx_stuff_bit;
    wire        rx_destuffed_valid;
    wire        stuff_error;
    wire        stuff_en;
    wire        stuff_reset;
    wire        crc_init;
    wire        crc_en;
    wire        crc_bit_in;
    wire [14:0] crc_val;
    wire        err_tx_pulse;
    wire        ack_err_pulse;
    wire        err_rx_pulse;
    wire        err_rx_severe_pulse;
    wire        tx_success_pulse;
    wire        rx_success_pulse;

    // Acceptance Filter
    // Filter on base ID [10:0] for both std and ext frames
    // cfg_amr bit=1 means don't care
    // 11'h7FF accepts all frames (default)
    wire [10:0] id_masked_rx  = fsm_rx_id  & (~cfg_amr);
    wire [10:0] id_masked_acr = cfg_acr     & (~cfg_amr);
    wire        filter_pass   = (id_masked_rx == id_masked_acr);

    // Gate rx_valid through acceptance filter
    wire        can_rx_valid = fsm_rx_valid & filter_pass;

    // Physical layer
    assign can_tx = fsm_tx_active ? stuffed_tx_bit : 1'b1;

    wire effective_rx = loopback_en ? can_tx : can_rx;

    assign status_busy = can_busy_w;
    assign status_err  = is_error_passive;
    assign bus_off     = can_is_bus_off;

    wire can_busy_w;

    // Submodule instantiations

    // 1. Bit Timing Logic
    can_btl u_btl (
        .clk            (clk),
        .rst_n          (rst_n),
        .can_rx         (effective_rx),
        .brp            (cfg_brp),
        .prop_seg       (cfg_prop_seg),
        .phase_seg1     (cfg_phase_seg1),
        .phase_seg2     (cfg_phase_seg2),
        .sjw            (cfg_sjw),
        .sync_req       (fsm_sync_req),
        .bus_idle       (fsm_bus_idle),
        .tx_bit_out     (can_tx),
        .tq_pulse       (),
        .sample_point   (sample_point),
        .bit_end        (bit_end),
        .rx_sample      (rx_sample),
        .hard_sync_done (hard_sync_done)
    );

    // 2. CRC-15 Engine
    can_crc15 u_crc (
        .clk      (clk),
        .rst_n    (rst_n),
        .crc_init (crc_init),
        .crc_en   (crc_en),
        .bit_in   (crc_bit_in),
        .crc_out  (crc_val)
    );

    // 3. Bit Stuffing & Destuffing
    can_bit_stuff u_stuff (
        .clk                (clk),
        .rst_n              (rst_n),
        .stuff_reset        (stuff_reset),
        .stuff_en           (stuff_en),
        .tx_bit_in          (fsm_tx_bit),
        .tx_advance         (bit_end),
        .tx_bit_out         (stuffed_tx_bit),
        .stuff_inserted     (stuff_inserted),
        .tx_stuff_req       (tx_stuff_req),
        .rx_sample_pulse    (sample_point),
        .rx_bit_in          (rx_sample),
        .rx_destuffed_valid (rx_destuffed_valid),
        .stuff_error        (stuff_error),
        .rx_expect_stuff    (rx_expect_stuff),
        .rx_stuff_bit       (rx_stuff_bit)
    );

    // 4. Fault Confinement
    can_error u_err (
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
        .tec                 (can_tec),
        .rec                 (can_rec),
        .is_error_active     (is_error_active),
        .is_error_passive    (is_error_passive),
        .is_bus_off          (can_is_bus_off)
    );

    // 5. Protocol FSM (CAN 2.0A/B)
    can_fsm u_fsm (
        .clk                (clk),
        .rst_n              (rst_n),
        .sample_point       (sample_point),
        .bit_end            (bit_end),
        .rx_sample          (rx_sample),
        .hard_sync_done     (hard_sync_done),
        .sync_req           (fsm_sync_req),
        .stuff_inserted     (stuff_inserted),
        .tx_stuff_req       (tx_stuff_req),
        .rx_expect_stuff    (rx_expect_stuff),
        .rx_stuff_bit       (rx_stuff_bit),
        .rx_destuffed_valid (rx_destuffed_valid),
        .stuff_error        (stuff_error),
        .stuff_en           (stuff_en),
        .stuff_reset        (stuff_reset),
        .crc_init           (crc_init),
        .crc_en             (crc_en),
        .crc_bit_in         (crc_bit_in),
        .crc_val            (crc_val),
        .is_error_active    (is_error_active),
        .is_bus_off         (can_is_bus_off),
        .err_tx_pulse       (err_tx_pulse),
        .ack_err_pulse      (ack_err_pulse),
        .err_rx_pulse       (err_rx_pulse),
        .err_rx_severe_pulse(err_rx_severe_pulse),
        .tx_success_pulse   (tx_success_pulse),
        .rx_success_pulse   (rx_success_pulse),
        .tx_start           (can_tx_start),
        .loopback_en        (loopback_en),
        .tx_ide             (can_tx_ide),
        .tx_rtr             (can_tx_rtr),
        .tx_id              (can_tx_id),
        .tx_ext_id          (can_tx_ext_id),
        .tx_dlc             (can_tx_dlc),
        .tx_data            (can_tx_data),
        .tx_bit_bus         (stuffed_tx_bit),
        .rx_valid           (fsm_rx_valid),
        .rx_ide             (fsm_rx_ide),
        .rx_rtr             (fsm_rx_rtr),
        .rx_id              (fsm_rx_id),
        .rx_ext_id          (fsm_rx_ext_id),
        .rx_dlc             (fsm_rx_dlc),
        .rx_data            (fsm_rx_data),
        .tx_bit             (fsm_tx_bit),
        .tx_active          (fsm_tx_active),
        .busy               (can_busy_w),
        .bus_idle           (fsm_bus_idle)
    );

    // 6. Register Bank
    can_reg_bank u_regs (
        .clk              (clk),
        .rst_n            (rst_n),
        .cs_n             (cs_n),
        .we_n             (we_n),
        .oe_n             (oe_n),
        .addr             (addr),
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
        .tx_start         (can_tx_start),
        .tx_ide           (can_tx_ide),
        .tx_rtr           (can_tx_rtr),
        .tx_id            (can_tx_id),
        .tx_ext_id        (can_tx_ext_id),
        .tx_dlc           (can_tx_dlc),
        .tx_data          (can_tx_data),
        .can_busy         (can_busy_w),
        .rx_valid         (can_rx_valid),
        .rx_ide           (fsm_rx_ide),
        .rx_rtr           (fsm_rx_rtr),
        .rx_id            (fsm_rx_id),
        .rx_ext_id        (fsm_rx_ext_id),
        .rx_dlc           (fsm_rx_dlc),
        .rx_data          (fsm_rx_data),
        .can_tec          (can_tec),
        .can_rec          (can_rec),
        .is_error_passive (is_error_passive),
        .is_bus_off       (can_is_bus_off),
        .tx_success_pulse (tx_success_pulse)
    );

    // 7. Ring Oscillator
    ring_oscillator u_ring (
        .osc_en  (osc_en),
        .osc_out (osc_out)
    );

endmodule
