// Barrel Shifter Module
module barrel_shifter #(parameter N = 8, parameter M = 3) (
    input [N-1:0] data,       // Input data word
    input [M-1:0] shamt,      // Shift amount
    input dir,                // Direction control: 0 for left, 1 for right
    input arith,              // Arithmetic shift control for right shifts
    output reg [N-1:0] out    // Shifted output data
);

// Intermediate results for left and right shifts
wire [N-1:0] shift_left;       // Intermediate result for left shift
wire [N-1:0] shift_right;      // Intermediate result for right shift
wire fill_bit;                 // Fill bit for arithmetic right shift

// Determine the fill bit for arithmetic right shifts
// If arith is set, use the MSB of data as the fill bit; otherwise, use 0
assign fill_bit = arith ? data[N-1] : 1'b0;

// Generate the left-shifted result
// Fix: Directly use the left shift operator for left shifts
assign shift_left = data << shamt;

// Generate the right-shifted result
// Fix: Use concatenation and bitwise operations to handle both logical and arithmetic right shifts
assign shift_right = arith ? 
                     // Arithmetic right shift: fill the leftmost bits with the fill_bit
                     ({N{fill_bit}} << (N - shamt)) | (data >> shamt) : 
                     // Logical right shift: fill the leftmost bits with zeros
                     (data >> shamt);

// Assign the final output based on the direction control
always @(*) begin
    // Fix: Use a combinational always block to select the final shifted result
    if (dir)
        out = shift_right;  // Use the right shift result if dir is 1
    else
        out = shift_left;   // Use the left shift result if dir is 0
end

endmodule