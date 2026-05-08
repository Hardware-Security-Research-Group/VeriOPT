// Step 1: Declare the module TopModule with the required inputs and outputs
module TopModule (
    input do_sub,
    input [7:0] a,
    input [7:0] b,
    output reg [7:0] out,
    output reg result_is_zero
);

// Step 2: Use an always block to perform the addition or subtraction based on the do_sub flag
always @(*) begin
    // Step 3: Use a case statement to perform the addition or subtraction
    case (do_sub)
        0: out = a + b; // Perform addition when do_sub is 0
        1: out = a - b; // Perform subtraction when do_sub is 1
    endcase

    // Step 4: Set the result_is_zero flag based on the corrected condition
    // Check if the out value is equal to 0
    if (out == 0) begin
        result_is_zero = 1; // Set result_is_zero to 1 if out is 0
    end else begin
        result_is_zero = 0; // Set result_is_zero to 0 if out is not 0
    end
end

endmodule