module barrel_shifter #(parameter N = 8, parameter M = 3) (
    input [N-1:0] data,     // Input data word
    input [M-1:0] shamt,    // Shift amount control signal
    input dir,              // Direction control signal: 0 for left, 1 for right
    input arith,            // Optional: used for arithmetic right shifts
    output [N-1:0] out      // Shifted output data
);

    // Fix: Use signed wire to handle arithmetic right shifts with sign extension
    wire signed [N-1:0] signed_data = data;

    // Intermediate results
    wire [N-1:0] shift_left_result, shift_right_result;

    // Fix: Implement left shift using dynamic shift
    assign shift_left_result = data << shamt;  // Left shift logic: shift `data` by `shamt` positions to the left

    // Fix: Implement right shift with proper sign extension for arithmetic shifts
    assign shift_right_result = (arith) ? signed_data >>> shamt : data >> shamt;

    // Combine results based on the direction signal
    assign out = (dir == 1'b0) ? shift_left_result : shift_right_result;

endmodule