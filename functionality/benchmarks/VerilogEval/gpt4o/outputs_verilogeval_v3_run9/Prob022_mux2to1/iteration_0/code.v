// Module Declaration
module TopModule(
    input wire a,       // Input a
    input wire b,       // Input b
    input wire sel,     // Selector input
    output wire out     // Output
);

// Step 2: Implement Multiplexer Logic
// Use the conditional operator to choose between inputs a and b based on sel
assign out = (sel == 1'b0) ? a : b;

endmodule