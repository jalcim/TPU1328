`timescale 1ns/10ps
`celldefine
module sg13g2_ebufn_8 (Z, A, TE_B);
	output Z;
	input A, TE_B;
	bufif0 (Z, A, TE_B);
endmodule
`endcelldefine
