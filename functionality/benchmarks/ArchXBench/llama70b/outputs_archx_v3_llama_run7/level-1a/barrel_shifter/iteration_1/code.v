// Step 1: Module Declaration and Parameterization
module barrel_shifter #(
    parameter N = 8,  // Data bit-width
    parameter M = 4   // Shift amount control width
)(
    input [N-1:0] data,  // Input data
    input [M-1:0] shamt,  // Shift amount control signal
    input dir,  // Direction control signal
    input arith,  // Optional: used when performing right arithmetic shifts
    output [N-1:0] out  // Shifted output data
);

// Step 2: Input and Output Signal Declaration
// Fix: Declare shifted_data, right_shifted_data, and shifted_data_direction as regs
reg [N-1:0] shifted_data;  // Intermediate signal to hold the shifted data
reg [N-1:0] right_shifted_data;  // Intermediate signal to hold the right shifted data
reg [N-1:0] shifted_data_direction;  // Intermediate signal to hold the shifted data direction

// Step 3: Left Shift Logic
// Fix: Use the modulus operator to handle shift amounts greater than the data width
always @(*) begin
    // Perform left shift operation
    shifted_data = data << (shamt % N);
end

// Step 4: Right Shift Logic
// Fix: Use the modulus operator to handle shift amounts greater than the data width
always @(*) begin
    // Perform right shift operation
    if (arith) begin
        // Arithmetic right shift
        right_shifted_data = $signed(data) >>> (shamt % N);
    end else begin
        // Logical right shift
        right_shifted_data = data >> (shamt % N);
    end
end

// Step 5: Direction Control Logic
// Fix: Use the dir signal to select between left and right shift operations
always @(*) begin
    // Select the shifted data based on the dir signal
    if (dir == 1'b0) begin
        // Left shift
        shifted_data_direction = shifted_data;
    end else begin
        // Right shift
        shifted_data_direction = right_shifted_data;
    end
end

// Step 6: Output Assignment
// Fix: Assign the shifted data to the output signal
assign out = shifted_data_direction;

endmodule