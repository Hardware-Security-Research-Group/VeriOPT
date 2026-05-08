module barrel_shifter #(parameter N = 8, parameter M = 3) (
    input [N-1:0] data,  // Input data to be shifted
    input [M-1:0] shamt, // Shift amount
    input dir,           // Direction of shift (0 = left, 1 = right)
    input arith,         // Arithmetic shift control for right shifts
    output [N-1:0] out   // Output shifted data
);

    // Intermediate signals for shifted data
    wire [N-1:0] shift_left;
    wire [N-1:0] shift_right_logic;
    wire [N-1:0] shift_right_arith;

    // Step 3: Shift Logic
    // Left Shift Logic
    assign shift_left = data << shamt;

    // Right Shift Logic
    // Logical right shift
    assign shift_right_logic = data >> shamt;

    // Arithmetic right shift
    assign shift_right_arith = (arith) ? 
        ({{N{data[N-1]}}, data} >> shamt) :  // Sign extend if arithmetic
        (data >> shamt);                     // Logical shift otherwise

    // Step 4-5: Select the appropriate shift based on control signals
    assign out = (dir == 0) ? shift_left : // If dir is 0, perform left shift
                 (arith == 0) ? shift_right_logic : // If dir is 1 and arith is 0, perform logical right shift
                 shift_right_arith; // If dir is 1 and arith is 1, perform arithmetic right shift

endmodule