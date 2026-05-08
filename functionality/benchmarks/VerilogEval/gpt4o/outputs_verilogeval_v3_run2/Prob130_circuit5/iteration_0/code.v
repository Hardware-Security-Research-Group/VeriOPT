module TopModule (
    input [3:0] a,  // 4-bit input a
    input [3:0] b,  // 4-bit input b
    input [3:0] c,  // 4-bit input c
    input [3:0] d,  // 4-bit input d
    input [3:0] e,  // 4-bit input e
    output reg [3:0] q // 4-bit output q
);

// Implementation Plan Execution:
// Step 1: Declare the Module
// Already done in the module header.

// Step 2: Implement the Multiplexer Logic
always @(*) begin
    case (c) 
        4'd0: q = b; // Step 3a: If c == 0, output is b
        4'd1: q = e; // Step 3b: If c == 1, output is e
        4'd2: q = a; // Step 3c: If c == 2, output is a
        4'd3: q = d; // Step 3d: If c == 3, output is d
        default: q = 4'b1111; // Step 3e: If c >= 4, output is f (1111)
    endcase
end

// Step 4: End the Module
// The module is properly closed with the `endmodule` statement below.

endmodule