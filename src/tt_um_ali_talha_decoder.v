/*
 * 2-to-4 decoder with active-low enable and active-low outputs
 * Lab Manual Part 1, Lab 5 (Islam and Singh). Assignment 22, Talha Ali (ho9759).
 * E = 0 enables the decoder; the selected output D[BA] goes LOW, the others stay HIGH.
 * E = 1 disables it and all four outputs are HIGH.
 */
`default_nettype none

module tt_um_ali_talha_decoder (
    input  wire [7:0] ui_in,    // Dedicated inputs
    output wire [7:0] uo_out,   // Dedicated outputs
    input  wire [7:0] uio_in,   // IOs: Input path
    output wire [7:0] uio_out,  // IOs: Output path
    output wire [7:0] uio_oe,   // IOs: Enable path (active high: 0=input, 1=output)
    input  wire       ena,      // always 1 when the design is powered, so you can ignore it
    input  wire       clk,      // clock
    input  wire       rst_n     // reset_n - low to reset
);

  // decoder inputs
  wire A = ui_in[0];
  wire B = ui_in[1];
  wire E = ui_in[2];
  wire [3:0] D;

  // same equations as the lab manual
  assign D[0] = ~(~A & ~B & ~E);
  assign D[1] = ~(~A &  B & ~E);
  assign D[2] = ~( A & ~B & ~E);
  assign D[3] = ~( A &  B & ~E);

  // outputs
  assign uo_out  = {4'b0000, D};
  assign uio_out = 8'b0;
  assign uio_oe  = 8'b0;

  // List all unused inputs to prevent warnings
  wire _unused = &{ena, clk, rst_n, ui_in[7:3], uio_in, 1'b0};

endmodule
