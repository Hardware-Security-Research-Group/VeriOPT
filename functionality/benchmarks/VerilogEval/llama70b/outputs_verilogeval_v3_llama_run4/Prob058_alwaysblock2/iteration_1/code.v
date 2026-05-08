// Implementation of TopModule as per the specification
module TopModule(
    input clk, // Input clock signal
    input a,   // First input signal
    input b,   // Second input signal
    output reg out_assign, // Output for assign statement implementation
    output reg out_always_comb, // Output for combinational always block implementation
    output reg out_always_ff // Output for clocked always block implementation
);

// Step 1: Implement XOR gate using assign statement
// This directly connects the output to the XOR of inputs a and b
assign out_assign = a ^ b; // Implementing XOR gate using assign statement

// Step 2 & 3: Implement XOR gate using combinational always block
// This block is sensitive to changes in a and b
always @(*) begin // Combinational always block
    // Assign the XOR of a and b to out_always_comb
    out_always_comb = a ^ b; // Implementing XOR gate using combinational always block
end

// Step 4: Implement XOR gate using clocked always block
// This block is sensitive to the positive edge of clk
always @(posedge clk) begin // Clocked always block
    // Assign the XOR of a and b to out_always_ff
    out_always_ff = a ^ b; // Implementing XOR gate using clocked always block
end

// Fix: Initialize out_always_ff to avoid any potential issues with uninitialized values
// This is done using an initial block
initial begin
    out_always_ff = 1'b0; // Initializing out_always_ff to 0
end

// Fix: Declare out_always_comb as a reg instead of a wire
// This is already done in the module declaration

endmodule