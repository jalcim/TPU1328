`ifdef _udp_def_ihp_latch_
`else
`define _udp_def_ihp_latch_
primitive ihp_latch (q, v, clk, d);
	output q;
	reg q;
	input v, clk, d;
	table
		* ? ? : ? : x;
		? 1 0 : ? : 0;
		? 1 1 : ? : 1;
		? x 0 : 0 : -;
		? x 1 : 1 : -;
		? 0 ? : ? : -;
	endtable
endprimitive
`endif

// type: gclk
`timescale 1ns/10ps
`celldefine
module sg13g2_lgcp_1 (GCLK, GATE, CLK);
	output GCLK;
	input GATE, CLK;
	reg notifier;

	// Function
	wire int_fwire_clk, int_fwire_int_GATE;

	not (int_fwire_clk, CLK);
	ihp_latch (int_fwire_int_GATE, notifier, int_fwire_clk, GATE);
	and (GCLK, CLK, int_fwire_int_GATE);

endmodule
`endcelldefine
