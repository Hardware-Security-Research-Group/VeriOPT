// Module declaration with parameters for data width (N) and shift amount control width (M)
module barrel_shifter #(
    parameter N = 8,  // Data width
    parameter M = $clog2(N)  // Shift amount control width
)(
    input [N-1:0] data,  // Input data
    input [M-1:0] shamt,  // Shift amount
    input dir,  // Direction (0 for left shift, 1 for right shift)
    input arith,  // Arithmetic shift (1 for arithmetic right shift, 0 for logical right shift)
    output reg [N-1:0] out  // Output
);

// Combinational logic to perform the shift operation
always @(*) begin
    // Check the direction of the shift
    if (dir == 0) begin
        // Left shift: shift the data to the left by the specified amount
        out = data << shamt;
    end else if (arith == 1) begin
        // Arithmetic right shift: sign-extend the most significant bit and shift to the right
        // Fix: Use $signed to sign-extend the input data before shifting
        out = $signed({{(N){data[N-1]}}, data}) >>> shamt;
    end else begin
        // Logical right shift: fill the vacant bits with zeros and shift to the right
        out = data >> shamt;
    end
end

endmodule