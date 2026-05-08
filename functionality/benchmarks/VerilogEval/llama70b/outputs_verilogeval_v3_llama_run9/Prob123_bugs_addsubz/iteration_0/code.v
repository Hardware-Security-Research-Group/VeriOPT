// Step 1.1: Declare the module TopModule with the given input and output ports.
module TopModule (
    input do_sub,
    input [7:0] a,
    input [7:0] b,
    output reg [7:0] out,
    output reg result_is_zero
);

// Step 2.1: Fix the bug by changing the condition to compare out with 0
// Step 3.1: Implement the adder-subtractor logic using a case statement
// Step 3.2: Assign the out signal the correct value based on the do_sub input
always @(*) begin
    // Step 3.1: Implement the adder-subtractor logic using a case statement
    case (do_sub)
        0: out = a + b; // Add a and b when do_sub is 0
        1: out = a - b; // Subtract b from a when do_sub is 1
    endcase
    
    // Step 4.1: Assign the result_is_zero flag a value of 1 when the out signal is zero
    // Step 4.2: Assign the result_is_zero flag a value of 0 when the out signal is not zero
    if (out == 0) // Step 2.1: Fix the bug by changing the condition to compare out with 0
        result_is_zero = 1; // Set result_is_zero to 1 when out is 0
    else
        result_is_zero = 0; // Set result_is_zero to 0 when out is not 0
end

endmodule