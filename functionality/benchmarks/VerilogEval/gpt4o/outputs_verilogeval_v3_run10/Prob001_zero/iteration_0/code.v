module TopModule (
    output zero // Step 1: Declare the module with the specified output port
);

// Step 2: Declare the output port as a 1-bit signal
// This is inherently done by the output declaration in the module.

// Step 3: Assign a constant logic LOW value to the output port
assign zero = 1'b0;

endmodule