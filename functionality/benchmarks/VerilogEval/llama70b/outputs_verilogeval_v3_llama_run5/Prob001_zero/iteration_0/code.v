module TopModule(
    // Step 1: Declare the module with the correct interface
    output zero
);
    // Step 2: Determine the output logic
    // Since the module should always output a LOW, we can simply assign the value 0 to the output port zero
    // Step 3: Write the output assignment
    assign zero = 1'b0; // always output a LOW
endmodule