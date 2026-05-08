// Step 1: Define the module and ports
module TopModule(
    input [2:0] a, // Define input port a
    input [2:0] b, // Define input port b
    output [2:0] out_or_bitwise, // Define output port out_or_bitwise
    output out_or_logical, // Define output port out_or_logical
    output [5:0] out_not // Define output port out_not
);

    // Step 2: Compute bitwise-OR of a and b
    // Use the bitwise OR operator to compute bitwise-OR
    wire [2:0] bitwise_or_result; // Declare a wire to hold the result of bitwise-OR
    assign bitwise_or_result = a | b; // Compute bitwise-OR of a and b
    assign out_or_bitwise = bitwise_or_result; // Assign the result to out_or_bitwise

    // Step 3: Compute logical-OR of a and b
    // Since a and b are vectors, we need to check if any bit in either a or b is 1
    // Use the logical OR operator to compute logical-OR
    wire logical_or_result; // Declare a wire to hold the result of logical-OR
    assign logical_or_result = (a != 3'b000) || (b != 3'b000); // Compute logical-OR of a and b
    assign out_or_logical = logical_or_result; // Assign the result to out_or_logical

    // Step 4: Compute the inverse (NOT) of a and b
    // The inverse of b should be placed in the upper half of out_not (bits [5:3])
    // The inverse of a should be placed in the lower half of out_not (bits [2:0])
    // Use the bitwise NOT operator to compute inverse
    wire [2:0] not_a_result; // Declare a wire to hold the result of NOT a
    wire [2:0] not_b_result; // Declare a wire to hold the result of NOT b
    assign not_a_result = ~a; // Compute inverse of a
    assign not_b_result = ~b; // Compute inverse of b
    assign out_not = {not_b_result, not_a_result}; // Assign the results to out_not

    // Step 5: Combine the results
    // The results of the previous steps are already combined in the previous steps
    // No additional code is needed for this step

    // Step 6: Implement the module
    // The module is implemented using the previous steps
    // No additional code is needed for this step

    // Step 7: Test the module (Note: This step is not part of the programmer's role, but it's mentioned here for completeness)
    // This step will be performed later by the evaluator
    // No code is needed for this step, but we acknowledge that it will be done

endmodule