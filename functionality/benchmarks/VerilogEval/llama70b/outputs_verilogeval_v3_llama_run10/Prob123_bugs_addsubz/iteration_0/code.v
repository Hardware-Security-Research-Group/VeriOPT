module TopModule (
    input do_sub,
    input [7:0] a,
    input [7:0] b,
    output reg [7:0] out,
    output reg result_is_zero
);

// Step 1: Declare the module TopModule with the correct inputs and outputs
// (already done above)

// Step 2: Use an always block to perform the addition or subtraction operation based on the do_sub input
always @(*) begin
    // Step 3: Set the out signal to the result of the operation
    case (do_sub)
        0: out = a + b; // perform addition
        1: out = a - b; // perform subtraction
    endcase

    // Step 4: Check if the out signal is zero and set the result_is_zero flag accordingly
    // Step 5: Use the correct syntax to check for zero, which is out == 0
    if (out == 0) begin
        result_is_zero = 1'b1; // set result_is_zero to 1 if out is zero
    end else begin
        result_is_zero = 1'b0; // set result_is_zero to 0 if out is not zero
    end
end

endmodule