`timescale 1ns/10ps
`celldefine
module sg13g2_inv_16 (Y, A);
	output Y;
	input A;
	not (Y, A);
endmodule
`endcelldefine
