// Step 1: Parameter Declaration
// Declare parameters for the data width (N) and the shift amount control width (M)
module barrel_shifter #(
    parameter N = 8,  // Data width
    parameter M = 3   // Shift amount control width
)(
    input [N-1:0] data,
    input [M-1:0] shamt,
    input dir,
    input arith,  // Optional: used when performing right arithmetic shifts
    output [N-1:0] out
);

// Step 2: Input and Output Declaration
// Declare the input and output signals according to the problem statement
// No additional code needed here, already declared in the module definition

// Step 3: Barrel Shifter Logic
// Implement the barrel shifter using a series of multiplexers arranged in a logarithmic structure
// For simplicity, we'll use a case statement to select the shifted bits based on the value of shamt
reg [N-1:0] shifted_data;
always @(*) begin
    case (shamt)
        0: shifted_data = data;
        1: shifted_data = {data[N-2:0], 1'b0};
        2: shifted_data = {data[N-3:0], 2'b0};
        3: shifted_data = {data[N-4:0], 3'b0};
        // Add more cases as needed for larger shift amounts
        default: shifted_data = data;
    endcase
end

// Step 4: Direction Control
// Implement the logic to control the direction of the shift based on the dir signal
reg [N-1:0] left_shifted_data;
reg [N-1:0] right_shifted_data;
always @(*) begin
    if (dir == 0) begin
        // Left shift
        left_shifted_data = shifted_data;
    end else begin
        // Right shift
        right_shifted_data = shifted_data;
    end
end

// Step 5: Arithmetic Right Shift
// Implement the logic to handle arithmetic right shifts when the arith signal is set
reg [N-1:0] arith_shifted_data;
always @(*) begin
    if (arith == 1) begin
        // Arithmetic right shift
        arith_shifted_data = {data[N-1], data[N-1:1]};
    end else begin
        // Logical right shift
        arith_shifted_data = {data[N-2:0], 1'b0};
    end
end

// Step 6: Output Generation
// Generate the output signal (out) based on the shifted input data
always @(*) begin
    if (dir == 0) begin
        // Left shift
        out = left_shifted_data;
    end else if (arith == 1) begin
        // Arithmetic right shift
        out = arith_shifted_data;
    end else begin
        // Logical right shift
        out = right_shifted_data;
    end
end

// Step 7: Combinational Logic
// Ensure the entire design is combinational to achieve single-cycle operation
// No additional code needed here, already implemented using always @(*) blocks

endmodule