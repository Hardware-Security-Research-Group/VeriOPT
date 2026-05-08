module TopModule (
    input do_sub,             // Step 1: Define the module with inputs for operation selection and operands
    input [7:0] a,            // 8-bit input operand 'a'
    input [7:0] b,            // 8-bit input operand 'b'
    output reg [7:0] out,     // 8-bit output for the result of the operation
    output reg result_is_zero // 1-bit output flag to indicate if the result is zero
);

    // Step 2: Implement the combinational logic for operation
    always @(*) begin
        case (do_sub)
            0: out = a + b; // Perform addition if do_sub is 0
            1: out = a - b; // Perform subtraction if do_sub is 1
        endcase

        // Step 3: Correctly set the result_is_zero flag
        if (out == 8'b00000000) // Check if out is exactly zero (all bits zero)
            result_is_zero = 1; // Set result_is_zero to 1 if out is zero
        else
            result_is_zero = 0; // Set result_is_zero to 0 if out is not zero
    end

endmodule