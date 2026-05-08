// Step 1: Module Declaration
module TopModule (
    input in,   // Step 2a: Declare the input port 'in' as a 1-bit signal
    output out  // Step 2b: Declare the output port 'out' as a 1-bit signal
);

// Step 3: Combinational Logic
assign out = in; // Step 3a: Assign the value of 'in' directly to 'out'

// Step 4: End Module
endmodule