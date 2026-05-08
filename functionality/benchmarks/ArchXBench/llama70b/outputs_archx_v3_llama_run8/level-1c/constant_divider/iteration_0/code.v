// Step 1: Define the parameters and inputs/outputs
module const_div #(
    parameter WIDTH = 16,
    parameter DIVISOR = 10,
    parameter MUL_CONST = 6554,     // e.g., for 2^16 / 10
    parameter SHIFT_CONST = 16
) (
    input  [WIDTH-1:0] numerator,
    output [WIDTH-1:0] quotient
);

// Step 2: Compute the multiplication
// Perform the multiplication using a multiplier
wire [WIDTH*2-1:0] mult_result; // temporary register to store the result of the multiplication
assign mult_result = numerator * MUL_CONST; // multiplication operation

// Step 3: Perform the right shift
// Shift the result of the multiplication to the right by SHIFT_CONST bits
wire [WIDTH*2-1:0] shift_result_temp; // temporary register to store the result of the shift operation
assign shift_result_temp = mult_result >>> SHIFT_CONST; // right shift operation

// Step 4: Assign the quotient
// Assign the result of the shift operation to the quotient output
// Ensure that the quotient is an integer division result by truncating any fractional part
assign quotient = shift_result_temp[WIDTH-1:0]; // assign the quotient output

// No additional steps required, as the implementation is fully combinational

endmodule