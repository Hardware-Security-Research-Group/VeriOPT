// Step 1: Declare the Module
module TopModule (
    input in,     // Input port
    output out    // Output port
);

// Step 2: Implement the NOT Gate Logic
// Assign the inversion of the input 'in' to the output 'out'
assign out = ~in;

// Step 3: End the Module
endmodule