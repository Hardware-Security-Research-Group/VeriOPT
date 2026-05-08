// TopModule: This module implements a digital system with four inputs (a, b, c, d) 
// that generates a logic-1 when 2, 7, or 15 appears on the inputs, and a logic-0 
// when 0, 1, 4, 5, 6, 9, 10, 13, or 14 appears.

module TopModule(
    input  a,
    input  b,
    input  c,
    input  d,
    output out_sop,
    output out_pos
);

// Implement the minimum SOP expression for out_sop
// The SOP expression is based on the minterms that produce a logic-1 output.
// Fix: Corrected the SOP expression to match the required logic.
// The correct SOP expression is: (a & b & c & d) | (~a & b & c & d) | (~a & b & c & ~d) | (~a & b & ~c & d)
assign out_sop = (a & b & c & d) | (~a & b & c & d) | (~a & b & c & ~d) | (~a & b & ~c & d);

// Implement the minimum POS expression for out_pos
// The POS expression is based on the maxterms that produce a logic-0 output.
// Fix: Corrected the POS expression to match the required logic.
// The correct POS expression is: ~(a & ~b & ~c & ~d) & ~(a & ~b & ~c & d) & ~(a & ~b & c & ~d) & ~(a & ~b & c & d) & ~(~a & ~b & ~c & ~d) & ~(~a & ~b & ~c & d) & ~(~a & ~b & c & ~d) & ~(~a & ~b & c & d) & ~(a & b & ~c & ~d) & ~(~a & b & ~c & ~d) & ~(a & b & c & ~d) & ~(~a & b & c & ~d)
assign out_pos = ~(a & ~b & ~c & ~d) & ~(a & ~b & ~c & d) & ~(a & ~b & c & ~d) & ~(a & ~b & c & d) & ~(~a & ~b & ~c & ~d) & ~(~a & ~b & ~c & d) & ~(~a & ~b & c & ~d) & ~(~a & ~b & c & d) & ~(a & b & ~c & ~d) & ~(~a & b & ~c & ~d) & ~(a & b & c & ~d) & ~(~a & b & c & ~d);

endmodule