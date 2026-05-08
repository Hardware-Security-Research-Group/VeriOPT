module TopModule (
    input do_sub,
    input [7:0] a,
    input [7:0] b,
    output reg [7:0] out,
    output reg result_is_zero
);

    // Step 2: Always block for arithmetic operation
    always @(*) begin
        // Step 2a: Perform addition or subtraction based on do_sub signal
        case (do_sub)
            1'b0: out = a + b; // Addition operation
            1'b1: out = a - b; // Subtraction operation
            default: out = 8'b0; // Default case to prevent latches
        endcase

        // Step 3: Zero flag logic
        // Step 3a: Check if the result is zero and set result_is_zero accordingly
        if (out == 8'b0)
            result_is_zero = 1'b1; // Set result_is_zero to 1 if result is zero
        else
            result_is_zero = 1'b0; // Set result_is_zero to 0 if result is not zero
    end

endmodule