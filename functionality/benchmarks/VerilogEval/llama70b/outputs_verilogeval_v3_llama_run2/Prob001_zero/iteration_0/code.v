// Step 1: Declare the module
module TopModule(
    // output zero
    output zero
);

// Step 2: Implement the output logic
// Since the module should always output a LOW, we can directly assign the value 0 to the output port 'zero'.
assign zero = 1'b0; // assign 0 to the output port 'zero'

// No additional logic required, so no further implementation is needed

endmodule