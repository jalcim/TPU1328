`timescale 1ns/10ps
`celldefine
module sg13g2_einvn_4 (Z, A, TE_B);
	output Z;
	input A, TE_B;
	notif0 (Z, A, TE_B);
endmodule
`endcelldefine
