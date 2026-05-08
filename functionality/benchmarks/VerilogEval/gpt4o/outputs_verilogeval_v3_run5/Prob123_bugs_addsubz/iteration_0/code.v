// Define the module named 'TopModule'
module TopModule (
    input do_sub,             // Input to determine the operation (0 for add, 1 for subtract)
    input [7:0] a,            // 8-bit input operand 'a'
    input [7:0] b,            // 8-bit input operand 'b'
    output reg [7:0] out,     // 8-bit output for the result of the operation
    output reg result_is_zero // Flag to indicate if the result is zero
);

    // Step 2: Perform Addition or Subtraction
    always @(*) begin
        // Decide operation based on 'do_sub'
        case (do_sub)
            0: out = a + b;  // If 'do_sub' is 0, perform addition
            1: out = a - b;  // If 'do_sub' is 1, perform subtraction
        endcase

        // Step 3: Determine Zero Flag
        if (out == 8'b00000000) // Check if 'out' is zero
            result_is_zero = 1; // If 'out' is zero, set 'result_is_zero' to 1
        else
            result_is_zero = 0; // If 'out' is not zero, set 'result_is_zero' to 0
    end

endmodule