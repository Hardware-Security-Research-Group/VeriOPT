module TopModule (
    input do_sub,
    input [7:0] a,
    input [7:0] b,
    output reg [7:0] out,
    output reg result_is_zero
);

    // Step 1: Implement the Adder-Subtractor Logic
    always @(*) begin
        case (do_sub)
            0: out = a + b;   // If do_sub is 0, perform addition
            1: out = a - b;   // If do_sub is 1, perform subtraction
        endcase

        // Step 2: Implement the Zero Flag Logic
        // Check if the result 'out' is zero
        if (out == 8'b0)
            result_is_zero = 1;  // Set result_is_zero to 1 if out is zero
        else
            result_is_zero = 0;  // Set result_is_zero to 0 if out is not zero
    end

endmodule