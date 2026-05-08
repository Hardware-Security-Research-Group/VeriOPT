module TopModule (
    input do_sub,
    input [7:0] a,
    input [7:0] b,
    output reg [7:0] out,
    output reg result_is_zero
);

    // Step 2: Combinational Logic for Addition/Subtraction
    always @(*) begin
        // Perform addition or subtraction based on 'do_sub'
        case (do_sub)
            0: out = a + b;  // Addition when do_sub is 0
            1: out = a - b;  // Subtraction when do_sub is 1
        endcase

        // Step 3: Zero Flag Logic
        // Check if 'out' is zero to set 'result_is_zero'
        if (out == 0)
            result_is_zero = 1;  // Set zero flag if 'out' is zero
        else
            result_is_zero = 0;  // Reset zero flag if 'out' is not zero
    end

endmodule