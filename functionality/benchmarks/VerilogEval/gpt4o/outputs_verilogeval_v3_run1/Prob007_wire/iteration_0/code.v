// Implementation of TopModule as a simple wire

// Step 1: Declare the module with the name 'TopModule'
module TopModule (
    // Step 2: Define the input and output ports
    input  in,     // 1-bit input port
    output out     // 1-bit output port
);

// Step 3: Connect the input to the output
// The module should behave like a wire, so we assign the input to the output
assign out = in;

// Step 4: End the module
endmodule