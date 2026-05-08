module TopModule (
    input do_sub,             // Input to determine add or subtract
    input [7:0] a,            // 8-bit input operand a
    input [7:0] b,            // 8-bit input operand b
    output reg [7:0] out,     // 8-bit output result
    output reg result_is_zero // Output flag to indicate if result is zero
);

    // Step 2: Addition/Subtraction Logic
    always @(*) begin
        // Perform addition or subtraction based on do_sub
        case (do_sub)
            0: out = a + b;  // If do_sub is 0, add a and b
            1: out = a - b;  // If do_sub is 1, subtract b from a
        endcase

        // Step 3: Zero Flag Logic
        // Check if the output result is zero and set the flag accordingly
        if (out == 8'b0)
            result_is_zero = 1; // Set flag if result is zero
        else
            result_is_zero = 0; // Reset flag if result is non-zero
    end

endmodule