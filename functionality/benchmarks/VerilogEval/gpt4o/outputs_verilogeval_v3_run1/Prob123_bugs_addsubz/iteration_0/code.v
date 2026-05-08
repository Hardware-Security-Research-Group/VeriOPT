module TopModule (
    input do_sub,
    input [7:0] a,
    input [7:0] b,
    output reg [7:0] out,
    output reg result_is_zero
);

    // Step 2: Modify the Always Block for Arithmetic Operations
    always @(*) begin
        // Step 2a: Use a case statement to choose between addition and subtraction
        case (do_sub)
            0: out = a + b;  // Perform addition if do_sub is 0
            1: out = a - b;  // Perform subtraction if do_sub is 1
        endcase

        // Step 3: Correct the Zero Flag Logic
        // Step 3a: Check if the output is zero and set result_is_zero accordingly
        if (out == 8'b0) 
            result_is_zero = 1;  // Set result_is_zero to 1 if out is zero
        else
            result_is_zero = 0;  // Otherwise, set result_is_zero to 0
    end

endmodule