// Step 1: Understand the Problem and Requirements
// The module TopModule has 4 input ports (a, b, c, d) and 2 output ports (out_sop, out_pos)
module TopModule(
  input  a,
  input  b,
  input  c,
  input  d,
  output out_sop,
  output out_pos
);

// Step 2: Determine the Minimum Sum-of-Products (SOP) Form
// The minterms are:
//   + 2: a = 0, b = 1, c = 0, d = 0
//   + 7: a = 0, b = 1, c = 1, d = 1
//   + 15: a = 1, b = 1, c = 1, d = 1
// We need to write the SOP expression using these minterms
assign out_sop = // Step 3: Implement the SOP Expression in Verilog
  (~a & b & ~c & ~d) | // minterm for 2
  (~a & b & c & d) |   // minterm for 7
  (a & b & c & d);    // minterm for 15

// Step 4: Determine the Minimum Product-of-Sums (POS) Form
// The maxterms are:
//   + 0: a = 0, b = 0, c = 0, d = 0
//   + 1: a = 0, b = 0, c = 0, d = 1
//   + 4: a = 0, b = 1, c = 0, d = 0
//   + 5: a = 0, b = 1, c = 0, d = 1
//   + 6: a = 0, b = 1, c = 1, d = 0
//   + 9: a = 1, b = 0, c = 0, d = 1
//   + 10: a = 1, b = 0, c = 1, d = 0
//   + 13: a = 1, b = 1, c = 0, d = 1
//   + 14: a = 1, b = 1, c = 1, d = 0
// We need to write the POS expression using these maxterms
assign out_pos = // Step 5: Implement the POS Expression in Verilog
  ~( (a & ~b & ~c & ~d) | // maxterm for 0
     (a & ~b & ~c & d) |   // maxterm for 1
     (~a & b & ~c & ~d) | // maxterm for 4
     (~a & b & ~c & d) |   // maxterm for 5
     (~a & b & c & ~d) |   // maxterm for 6
     (a & ~b & ~c & d) |   // maxterm for 9
     (a & ~b & c & ~d) |   // maxterm for 10
     (a & b & ~c & d) |   // maxterm for 13
     (a & b & c & ~d) );  // maxterm for 14

endmodule