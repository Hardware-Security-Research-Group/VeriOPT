module TopModule (
    output zero
);
    // Step 1: Define the module interface
    // Define the output port "zero" as a one-bit output
    // This is done in the module declaration above

    // Step 2: Determine the output logic
    // Since the module should always output a LOW, we can simply assign a constant value of 0 to the "zero" port
    // No additional logic or variables are required

    // Step 3: Implement the output logic
    // Use an assign statement to assign a constant value of 0 to the "zero" port
    assign zero = 1'b0; // Assign 0 to the output port "zero"
endmodule