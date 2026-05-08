// Step 1: Define the Module
module TopModule (
    // Step 2: Declare Input and Output Ports
    input in,        // Single-bit input port
    output out       // Single-bit output port
);

// Step 3: Implement Combinational Logic
assign out = in;     // Assign the output to the same value as the input

endmodule