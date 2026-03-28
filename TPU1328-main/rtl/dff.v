`ifndef __DFF__
 `define __DFF__

 `include "parallel_dff.v"
 `include "serial_dff.v"

module dff(i_data, i_clk, i_rst_n, o_data);
   parameter WAY = 1;
   parameter WIRE = 1;

   input [WAY*WIRE -1:0] i_data;
   input [WAY-1:0] i_clk, i_rst_n;
   output [WAY*WIRE-1:0] o_data;

    if (WAY > 1)
        begin
            parallel_dff #(.WAY(WAY), .WIRE(WIRE))
            parallel_dff_inst(.i_data(i_data),
	        .i_clk(i_clk),
	        .i_rst_n(i_rst_n),
	        .o_data(o_data));
        end
    else
        begin
            serial_dff #(.WIRE(WIRE))
            inst0(.i_data(i_data),
	        .i_clk(i_clk),
	        .i_rst_n(i_rst_n),
	        .o_data(o_data));
        end
endmodule

`endif
