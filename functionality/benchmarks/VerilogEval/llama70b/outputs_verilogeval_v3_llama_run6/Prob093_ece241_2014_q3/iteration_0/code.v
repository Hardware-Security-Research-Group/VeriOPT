// Step 1: Understand the Karnaugh Map
// Analyze the given Karnaugh map to identify the output values for each combination of inputs c and d.
// Identify the required output values for each combination of a and b.

// Step 2: Determine the Multiplexer Inputs
// Based on the Karnaugh map, determine the required input values for the 4-to-1 multiplexer for each combination of a and b.
// Identify the inputs that require 2-to-1 multiplexers to generate the required values.

// Step 3: Implement the 2-to-1 Multiplexers
// Implement the required 2-to-1 multiplexers using the inputs c and d.
// Use the 2-to-1 multiplexers to generate the required input values for the 4-to-1 multiplexer.
module mux2to1(a, b, sel, out);
  input a, b, sel;
  output out;
  assign out = sel ? b : a;
endmodule

// Step 4: Assign the Multiplexer Inputs
// Assign the outputs of the 2-to-1 multiplexers to the corresponding inputs of the 4-to-1 multiplexer.
// Ensure that the inputs are correctly assigned to the 4-to-1 multiplexer based on the values of a and b.

// Step 5: Implement the TopModule
// Implement the TopModule using the 2-to-1 multiplexers and the assigned inputs.
// Ensure that the module produces the correct 4-bit output, mux_in, based on the inputs c and d.
module TopModule(c, d, mux_in);
  input c, d;
  output [3:0] mux_in;
  wire i0, i1, i2, i3;

  // Implement the 2-to-1 multiplexers
  mux2to1 m1(c, 1'b0, d, i0);
  mux2to1 m2(1'b1, 1'b0, d, i1);
  mux2to1 m3(1'b1, 1'b0, d, i2);
  mux2to1 m4(1'b1, 1'b0, d, i3);

  assign mux_in[0] = i0;
  assign mux_in[1] = i1;
  assign mux_in[2] = i2;
  assign mux_in[3] = i3;
endmodule