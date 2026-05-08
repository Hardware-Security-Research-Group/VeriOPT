// Step 1: Module Declaration
module TopModule (
    input in,    // Step 2: Declare the input port 'in'
    output out   // Step 2: Declare the output port 'out'
);

// Step 3: NOT Gate Implementation
assign out = ~in; // Implement the NOT gate logic: invert 'in' and assign to 'out'

// Step 4: Endmodule Declaration
endmodule