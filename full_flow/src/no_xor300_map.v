// Techmap: Replace XOR300 (3-input XOR) with two XOR200 (2-input XOR) cells
// XOR300(IN1, IN2, IN3) -> XOR200(XOR200(IN1, IN2), IN3)
// Used to prevent DRT-0085 dead-end pin access on SCL CP8D 2-metal routing stack.
(* techmap_celltype = "XOR300" *)
module XOR300(IN1, IN2, IN3, OUT1);
    input  IN1, IN2, IN3;
    output OUT1;
    wire _mid_;
    XOR200 _xor_ab_ (.IN1(IN1), .IN2(IN2), .OUT1(_mid_));
    XOR200 _xor_c_  (.IN1(_mid_), .IN2(IN3), .OUT1(OUT1));
endmodule
