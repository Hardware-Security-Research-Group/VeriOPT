module TopModule (
    input do_sub,
    input [7:0] a,
    input [7:0] b,
    output reg [7:0] out,
    output reg result_is_zero
);

    // Step 2: Implement the logic for addition and subtraction
    always @(*) begin
        case (do_sub)
            0: out = a + b; // Perform addition when do_sub is 0
            1: out = a - b; // Perform subtraction when do_sub is 1
        endcase

        // Step 3: Correct the zero flag logic
        if (out == 8'b0) // Check if the result 'out' is zero
            result_is_zero = 1; // Set result_is_zero to 1 if out is zero
        else
            result_is_zero = 0; // Set result_is_zero to 0 if out is not zero
    end

endmodule