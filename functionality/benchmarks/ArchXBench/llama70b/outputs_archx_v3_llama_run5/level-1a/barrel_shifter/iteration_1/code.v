// Module declaration with parameters for data width (N) and shift amount control width (M)
module barrel_shifter #(
    parameter N = 8,  // Data width
    parameter M = $clog2(N)  // Shift amount control width
)(
    input [N-1:0] data,  // Input data
    input [M-1:0] shamt,  // Shift amount
    input dir,  // Direction (0 for left shift, 1 for right shift)
    input arith,  // Arithmetic shift (1 for arithmetic right shift, 0 for logical right shift)
    output reg [N-1:0] out  // Output (changed from wire to reg to allow assignment)
);

// Intermediate signal to hold the shifted data
reg [N-1:0] shifted_data;

// Combinational logic to perform the shift operation
always @(*) begin
    // Check the direction of the shift
    if (dir == 0) begin
        // Left shift: shift the data to the left by the specified amount
        shifted_data = data << shamt;
    end else if (arith == 1) begin
        // Arithmetic right shift: sign-extend the most significant bit and shift to the right
        shifted_data = { {(N){data[N-1]}}, data >> shamt };
    end else begin
        // Logical right shift: fill the vacant bits with zeros and shift to the right
        shifted_data = data >> shamt;
    end
end

// Assign the shifted data to the output
// Fix: Changed the output declaration from wire to reg to allow assignment
assign out = shifted_data;

endmodule