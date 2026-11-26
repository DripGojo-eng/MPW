`timescale 1ns / 1ps

(* keep_hierarchy = "true" *)
module ro_inv_stage (
    input  wire a,
    output wire y
);
`ifdef SYNTHESIS
    assign y = ~a;
`else
    assign #1 y = ~a;
`endif
endmodule

(* keep_hierarchy = "true" *)
module ro_nand_stage (
    input  wire a,
    input  wire b,
    output wire y
);
`ifdef SYNTHESIS
    assign y = ~(a & b);
`else
    assign #1 y = ~(a & b);
`endif
endmodule

module ring_oscillator (
    input  wire osc_en,
    output wire osc_out
);

    (* keep = "true" *) wire [14:0] stg;

    ro_nand_stage u_nand (
        .a (osc_en),
        .b (stg[14]),
        .y (stg[0])
    );

    genvar k;
    generate
        for (k = 0; k < 14; k = k + 1) begin : gen_inv
            ro_inv_stage u_inv (
                .a (stg[k]),
                .y (stg[k + 1])
            );
        end
    endgenerate

    reg [5:0] div;

    always @(posedge stg[14] or negedge osc_en) begin
        if (!osc_en) div[0] <= 1'b0;
        else         div[0] <= ~div[0];
    end

    always @(posedge div[0] or negedge osc_en) begin
        if (!osc_en) div[1] <= 1'b0;
        else         div[1] <= ~div[1];
    end

    always @(posedge div[1] or negedge osc_en) begin
        if (!osc_en) div[2] <= 1'b0;
        else         div[2] <= ~div[2];
    end

    always @(posedge div[2] or negedge osc_en) begin
        if (!osc_en) div[3] <= 1'b0;
        else         div[3] <= ~div[3];
    end

    always @(posedge div[3] or negedge osc_en) begin
        if (!osc_en) div[4] <= 1'b0;
        else         div[4] <= ~div[4];
    end

    always @(posedge div[4] or negedge osc_en) begin
        if (!osc_en) div[5] <= 1'b0;
        else         div[5] <= ~div[5];
    end

    assign osc_out = div[5];

endmodule