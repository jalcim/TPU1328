`ifndef __SHIFT_BUFFER__
 `define __SHIFT_BUFFER__

 `include "serial_dff.v"

module shift_buffer #(parameter WAY = 8,
                      parameter WIRE = 8
    )(input [WIRE-1:0] i_data,
      input            i_clk,
      input            i_rst_n,
      input            i_shift,
      output [WAY*WIRE-1:0] o_data);

    wire [WIRE-1:0] w_input;
    assign w_input = i_shift ? o_data[WAY*WIRE-1:(WAY-1)*WIRE] : i_data[WIRE-1:0];

    serial_dff #(.WIRE(WIRE))
    dff(.i_data(w_input),
        .i_clk(i_clk),
        .i_rst_n(i_rst_n),
        .o_data(o_data[WAY*WIRE-1:(WAY-1)*WIRE])
    );

    if (WAY > 1)
        begin : g
            shift_buffer #(.WAY(WAY-1), .WIRE(WIRE))
            sb (
                .i_data(o_data[WAY*WIRE-1:(WAY-1)*WIRE]),
                .i_clk(i_clk),
                .i_rst_n(i_rst_n),
                .i_shift(i_shift),
                .o_data(o_data[(WAY-1)*WIRE-1:0])
            );
        end

endmodule

`endif
