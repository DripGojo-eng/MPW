module sdf_init;
    initial begin
        $sdf_annotate("../runs/RUN/results/sta/can_top_rt.sdf", tb_can_top.dut);
    end
endmodule
