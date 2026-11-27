`timescale 1ns / 1ps

module ring_oscillator (
    input  wire osc_en,
    output wire osc_out
);

`ifdef SYNTHESIS
    // Use SCL CP8D cells directly so synthesis keeps the ring
    wire [10:0] ring;

    (* keep = "true", dont_touch = "true" *)
    NND200 u_nand (
        .IN1  (ring[10]),
        .IN2  (osc_en),
        .OUT1 (ring[0])
    );

    (* keep = "true", dont_touch = "true" *)
    INVR00 u_inv1  (.IN1(ring[0]),  .OUT1(ring[1]));
    (* keep = "true", dont_touch = "true" *)
    INVR00 u_inv2  (.IN1(ring[1]),  .OUT1(ring[2]));
    (* keep = "true", dont_touch = "true" *)
    INVR00 u_inv3  (.IN1(ring[2]),  .OUT1(ring[3]));
    (* keep = "true", dont_touch = "true" *)
    INVR00 u_inv4  (.IN1(ring[3]),  .OUT1(ring[4]));
    (* keep = "true", dont_touch = "true" *)
    INVR00 u_inv5  (.IN1(ring[4]),  .OUT1(ring[5]));
    (* keep = "true", dont_touch = "true" *)
    INVR00 u_inv6  (.IN1(ring[5]),  .OUT1(ring[6]));
    (* keep = "true", dont_touch = "true" *)
    INVR00 u_inv7  (.IN1(ring[6]),  .OUT1(ring[7]));
    (* keep = "true", dont_touch = "true" *)
    INVR00 u_inv8  (.IN1(ring[7]),  .OUT1(ring[8]));
    (* keep = "true", dont_touch = "true" *)
    INVR00 u_inv9  (.IN1(ring[8]),  .OUT1(ring[9]));
    (* keep = "true", dont_touch = "true" *)
    INVR00 u_inv10 (.IN1(ring[9]),  .OUT1(ring[10]));
`else
    // Behavioral delay model for simulation
    wire [10:0] ring;
    assign #1 ring[0]  = ~(ring[10] & osc_en);
    assign #1 ring[1]  = ~ring[0];
    assign #1 ring[2]  = ~ring[1];
    assign #1 ring[3]  = ~ring[2];
    assign #1 ring[4]  = ~ring[3];
    assign #1 ring[5]  = ~ring[4];
    assign #1 ring[6]  = ~ring[5];
    assign #1 ring[7]  = ~ring[6];
    assign #1 ring[8]  = ~ring[7];
    assign #1 ring[9]  = ~ring[8];
    assign #1 ring[10] = ~ring[9];
`endif

    reg [9:0] div_cnt;

    always @(posedge ring[0] or negedge osc_en) begin
        if (!osc_en)
            div_cnt <= 10'd0;
        else
            div_cnt <= div_cnt + 10'd1;
    end

    assign osc_out = div_cnt[9];

endmodule
