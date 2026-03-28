`ifndef __PARALLEL_DFF__
 `define __PARALLEL_DFF__

 `include "dff.v"
 `include "serial_dff.v"

module parallel_dff(i_data, i_clk, i_rst_n, o_data);
    parameter WAY = 1;
    parameter WIRE = 1;

    input [WAY-1:0] i_clk, i_rst_n;
    input  [(WAY*WIRE)-1 : 0] i_data;
    output [(WAY*WIRE)-1 : 0] o_data;

    serial_dff #(.WIRE(WIRE))
    dff1(.i_data(i_data[WIRE-1:0]),
	.i_clk(i_clk[0]),
	.i_rst_n(i_rst_n[0]),
	.o_data(o_data[WIRE-1:0]));

    if (WAY > 1)
        begin
            parallel_dff #(.WAY(WAY-1), .WIRE(WIRE))
            parallel_dff0(.i_data(i_data[WAY*WIRE-1 : WIRE]),
	        .i_clk(i_clk[WAY-1:1]),
	        .i_rst_n(i_rst_n[WAY-1:1]),
	        .o_data(o_data[WAY*WIRE-1 : WIRE]));
        end
endmodule

`endif
