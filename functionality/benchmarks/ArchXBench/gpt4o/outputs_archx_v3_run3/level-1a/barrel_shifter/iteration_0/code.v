// Barrel Shifter Module
module barrel_shifter #(parameter N = 8, parameter M = 3) (
    input [N-1:0] data,       // Input data word
    input [M-1:0] shamt,      // Shift amount
    input dir,                // Direction control: 0 for left, 1 for right
    input arith,              // Arithmetic shift control for right shifts
    output [N-1:0] out        // Shifted output data
);

wire [N-1:0] shift_left;       // Intermediate result for left shift
wire [N-1:0] shift_right;      // Intermediate result for right shift
wire fill_bit;                 // Fill bit for arithmetic right shift

// Determine the fill bit for arithmetic right shifts
// If arith is set, use the MSB of data as the fill bit; otherwise, use 0
assign fill_bit = arith ? data[N-1] : 1'b0;

// Generate the left-shifted result
assign shift_left = data << shamt;

// Generate the right-shifted result
// Use a generate block to handle arithmetic right shifts
generate
    genvar i;
    for (i = 0; i < N; i = i + 1) begin : gen_right_shift
        if (i < shamt) begin
            assign shift_right[i] = fill_bit; // Fill with fill_bit
        end else begin
            assign shift_right[i] = data[i - shamt];
        end
    end
endgenerate

// Select the final output based on the direction control
assign out = dir ? shift_right : shift_left;

endmodule