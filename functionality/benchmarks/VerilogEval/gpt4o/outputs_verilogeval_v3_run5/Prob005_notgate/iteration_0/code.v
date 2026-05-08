// Step 1: Declare the module with the specified interface
module TopModule (
    input in,    // 1-bit input port
    output out   // 1-bit output port
);

// Step 2: Implement the NOT gate logic
// Use an assign statement to invert the input 'in' and assign it to 'out'
assign out = ~in;

endmodule