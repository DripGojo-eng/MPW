`timescale 1ns/1ps
module tb_postlay;
    reg        clk = 0;
    reg        rst_n = 0;
    reg        can_rx = 1;
    wire       can_tx;
    reg        cs_n = 1;
    reg        we_n = 1;
    reg        oe_n = 1;
    reg  [2:0] addr = 0;
    reg  [7:0] din = 0;
    wire [7:0] dout;
    wire       irq;
    wire       status_busy;
    wire       status_err;
    wire       bus_off;
    reg        osc_en = 0;
    wire       osc_out;

    can_top dut (
        .clk(clk), .rst_n(rst_n),
        .can_rx(can_rx), .can_tx(can_tx),
        .cs_n(cs_n), .we_n(we_n), .oe_n(oe_n),
        .addr(addr), .din(din), .dout(dout),
        .irq(irq), .status_busy(status_busy),
        .status_err(status_err), .bus_off(bus_off),
        .osc_en(osc_en), .osc_out(osc_out)
    );

    always #25 clk = ~clk;

    task write_reg(input [2:0] a, input [7:0] d);
        begin
            @(negedge clk);
            addr = a; din = d; cs_n = 0; we_n = 0; oe_n = 1;
            @(negedge clk);
            cs_n = 1; we_n = 1;
        end
    endtask

    task read_reg(input [2:0] a, output [7:0] q);
        begin
            @(negedge clk);
            addr = a; cs_n = 0; we_n = 1; oe_n = 0;
            @(negedge clk);
            q = dout;
            cs_n = 1; oe_n = 1;
        end
    endtask

    integer errors = 0;
    integer cyc;
    integer tx_low_cnt = 0;
    reg [7:0] rval;

    initial begin
        rst_n = 0;
        repeat(10) @(posedge clk);
        rst_n = 1;
        repeat(5) @(posedge clk);

        // Configure BTL: BRP=9, prop=2, seg1=1, seg2=1
        write_reg(3'd2, 8'd9);
        write_reg(3'd3, 8'h21);
        write_reg(3'd1, 8'h10);
        // Read back BRP
        read_reg(3'd2, rval);
        if (rval !== 8'd9) begin
            $display("FAIL: BRP readback got %0d expected 9", rval);
            errors = errors + 1;
        end

        // Enable loopback (CTRL bit2=1) and set TX ID + DLC=2 + Data
        write_reg(3'd0, 8'h04);
        write_reg(3'd4, 8'h55); // ID[10:3]
        write_reg(3'd5, 8'h22); // ID[2:0]=1, DLC=2
        write_reg(3'd6, 8'hAB); // Data0
        write_reg(3'd6, 8'hCD); // Data1

        // Trigger TX (tx_req=1, loopback=1 -> 0x05)
        write_reg(3'd0, 8'h05);

        // Loopback can_tx -> can_rx and monitor for dominant bits + completion
        for (cyc = 0; cyc < 15000; cyc = cyc + 1) begin
            @(posedge clk);
            can_rx <= can_tx;
            if (can_tx === 1'b0) tx_low_cnt = tx_low_cnt + 1;
            if (can_tx === 1'bx || irq === 1'bx || bus_off === 1'bx) begin
                $display("FAIL: X on output at cycle %0d", cyc);
                errors = errors + 1;
                cyc = 15000;
            end
        end

        if (tx_low_cnt < 20) begin
            $display("FAIL: insufficient CAN TX activity (tx_low_cnt=%0d)", tx_low_cnt);
            errors = errors + 1;
        end
        if (status_err !== 1'b0 || bus_off !== 1'b0) begin
            $display("FAIL: unexpected error/bus_off (err=%b bus_off=%b)", status_err, bus_off);
            errors = errors + 1;
        end

        if (errors == 0)
            $display("PASS: 0 errors, tx_low_cnt=%0d, status_err=%b, bus_off=%b, irq=%b",
                     tx_low_cnt, status_err, bus_off, irq);
        else
            $display("FAIL: %0d errors", errors);
        $finish;
    end
endmodule
