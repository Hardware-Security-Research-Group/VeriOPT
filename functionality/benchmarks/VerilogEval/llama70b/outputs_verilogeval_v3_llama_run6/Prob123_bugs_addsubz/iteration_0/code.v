// Step 1: Declare the module TopModule with the specified inputs and outputs
module TopModule (
    input do_sub,
    input [7:0] a,
    input [7:0] b,
    output reg [7:0] out,
    output reg result_is_zero
);

// Step 2: Implement the adder-subtractor logic using a case statement
// Step 3: Fix the bug by changing the line if (~out) result_is_zero = 1; to if (out == 0) result_is_zero = 1;
always @(*) begin
    // Step 4: Assign the result of the addition or subtraction to the out output
    case (do_sub)
        0: out = a + b; // Perform addition
        1: out = a - b; // Perform subtraction
    endcase

    // Step 5: Assign the value of result_is_zero to the result_is_zero output
    if (out == 0) // Check if the output out is zero
        result_is_zero = 1; // Set result_is_zero to 1 if out is zero
    else
        result_is_zero = 0; // Set result_is_zero to 0 if out is not zero
end

endmodule