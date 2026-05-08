module TopModule (
    input do_sub,           // Control signal to determine operation: 0 for add, 1 for subtract
    input [7:0] a,          // 8-bit input operand a
    input [7:0] b,          // 8-bit input operand b
    output reg [7:0] out,   // 8-bit output for the result of the operation
    output reg result_is_zero // Output flag to indicate if the result is zero
);

    always @(*) begin
        // Step 2: Perform addition or subtraction based on do_sub signal
        case (do_sub)
            0: out = a + b; // Perform addition when do_sub is 0
            1: out = a - b; // Perform subtraction when do_sub is 1
        endcase

        // Step 3: Correctly check if the result is zero
        // Compare the output 'out' with zero to set result_is_zero
        result_is_zero = (out == 8'b00000000);
    end

endmodule