`ifndef __SERIAL_DFF__
 `define __SERIAL_DFF__

module serial_dff(i_data, i_clk, i_rst_n, o_data);
   parameter WIRE = 1;

   input [WIRE -1:0] i_data;
   input	     i_clk, i_rst_n;
   output [WIRE -1:0] o_data;

    (* keep *) sg13g2_dfrbpq_2 dff(
                   .Q(o_data[0]),
                   .D(i_data[0]),
                   .RESET_B(i_rst_n),
                   .CLK(i_clk)
               );

   if (WIRE > 1)
       begin : g
           serial_dff #(.WIRE(WIRE-1))
           r(.i_data(i_data[WIRE-1:1]),
	       .i_clk(i_clk),
	       .i_rst_n(i_rst_n),
	       .o_data(o_data[WIRE-1:1]));
       end
endmodule

`endif
