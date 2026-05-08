// Step 1: Module Declaration
// Declare the module TopModule with the specified input and output ports
module TopModule(
    // Input ports
    input [99:0] a,  // 100 bits
    input [99:0] b,  // 100 bits
    input sel,
    // Output port
    output [99:0] out  // 100 bits
);

// Step 2: Variable Declaration
// No additional variables are needed for this simple multiplexer implementation

// Step 3 & 4: Multiplexer Logic and Assignment
// Implement a 2-1 multiplexer using the sel signal to choose between inputs a and b
// Use the assign statement to continuously assign the selected input to the output out based on the value of sel
assign out = (sel == 1'b0) ? a : b;  // Step 3 & 4: When sel is 0, assign a to out; when sel is 1, assign b to out

// Step 5: End of Module
// End the module declaration
endmodule