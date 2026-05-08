// Step 1: Determine the Minimum Sum-of-Products (SOP) Form
// The input conditions that produce a logic-1 output are 2, 7, and 15
// The corresponding binary representations are 0010, 0111, and 1111

// Step 2: Determine the Minimum Product-of-Sums (POS) Form
// The input conditions that produce a logic-0 output are 0, 1, 4, 5, 6, 9, 10, 13, and 14
// The corresponding binary representations are 0000, 0001, 0100, 0101, 0110, 1001, 1010, 1101, and 1110

// Step 3: Implement the SOP Expression in Verilog
// Use the SOP expression to write the Verilog code for the out_sop output
module TopModule(
    input  a,  // input a
    input  b,  // input b
    input  c,  // input c
    input  d,  // input d
    output out_sop,  // output out_sop
    output out_pos  // output out_pos
);

// Step 4: Implement the POS Expression in Verilog
// Use the POS expression to write the Verilog code for the out_pos output
assign out_sop = (a == 0 && b == 0 && c == 1 && d == 0) ||  // 2
                 (a == 0 && b == 1 && c == 1 && d == 1) ||  // 7
                 (a == 1 && b == 1 && c == 1 && d == 1);  // 15

assign out_pos = ~( (a == 0 && b == 0 && c == 0 && d == 0) ||  // 0
                    (a == 0 && b == 0 && c == 0 && d == 1) ||  // 1
                    (a == 0 && b == 1 && c == 0 && d == 0) ||  // 4
                    (a == 0 && b == 1 && c == 0 && d == 1) ||  // 5
                    (a == 0 && b == 1 && c == 1 && d == 0) ||  // 6
                    (a == 1 && b == 0 && c == 0 && d == 1) ||  // 9
                    (a == 1 && b == 0 && c == 1 && d == 0) ||  // 10
                    (a == 1 && b == 1 && c == 0 && d == 1) ||  // 13
                    (a == 1 && b == 1 && c == 1 && d == 0) );  // 14

// Step 5: Define the Module Interface
// Already defined in the module declaration

// Step 6: Combine the SOP and POS Expressions
// Already combined in the assign statements

endmodule