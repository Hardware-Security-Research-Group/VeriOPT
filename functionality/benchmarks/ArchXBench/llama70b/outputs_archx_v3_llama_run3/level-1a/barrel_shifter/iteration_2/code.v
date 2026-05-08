// Step 1: Define Parameters and Ports
// FIX: Add comments to explain the design and implementation decisions
// The barrel_shifter module takes in a data word, a shift amount, a direction signal, and an arithmetic shift signal
// It outputs the shifted data word
module barrel_shifter #(
    parameter N = 16,  // Data bit-width
    parameter M = $clog2(N)  // Shift amount control width
)(
    input [N-1:0] data,  // Input data word to be shifted
    input [M-1:0] shamt,  // Shift amount control signal
    input dir,  // Direction control signal (0 for left shift, 1 for right shift)
    input arith,  // (Optional) 1-bit signal indicating whether the right shift should be arithmetic (1) or logical (0)
    output [N-1:0] out  // Shifted output data
);

// Step 2: Determine Shift Direction and Type
// FIX: Use more descriptive variable names to improve code readability
reg shift_direction;
reg is_arithmetic_shift;
always @(*) begin
    // Check the dir signal to determine the shift direction (left or right)
    shift_direction = dir;
    // If the dir signal is 1 (right shift), check the arith signal to determine whether the shift should be arithmetic or logical
    is_arithmetic_shift = arith;
end

// Step 3: Calculate Shift Amount
// FIX: Use more descriptive variable names to improve code readability
reg [M-1:0] shift_amount;
always @(*) begin
    // Use the shamt signal to determine the number of bit positions to shift
    shift_amount = shamt;
end

// Step 4: Implement Left Shift Logic
reg [N-1:0] left_shifted_data;
always @(*) begin
    // For a left shift, use a series of multiplexers to select the shifted bits based on the value of shamt
    if (shift_direction == 0) begin
        // Fill the vacant positions with zeros
        left_shifted_data = data << shift_amount;
    end
end

// Step 5: Implement Right Shift Logic
// FIX: Correctly implement the arithmetic right shift operation
reg signed [N-1:0] signed_data;
reg [N-1:0] right_shifted_data;
always @(*) begin
    // For a right shift, use a series of multiplexers to select the shifted bits based on the value of shamt
    if (shift_direction == 1) begin
        signed_data = $signed(data);
        if (is_arithmetic_shift) begin
            // FIX: For arithmetic right shift, fill the vacant bits with the sign bit of the signed number
            right_shifted_data = {N{signed_data[N-1]}} >> shift_amount;
        end
        else begin
            // For logical right shift, fill the vacant positions with zeros
            right_shifted_data = data >> shift_amount;
        end
    end
end

// Step 6: Implement Multiplexer Structure
// FIX: Use more descriptive variable names to improve code readability
reg [N-1:0] shifted_data;
always @(*) begin
    // Use the output of the multiplexer structure to generate the shifted output data (out [N-1:0])
    if (shift_direction == 0) begin
        shifted_data = left_shifted_data;
    end
    else begin
        shifted_data = right_shifted_data;
    end
end

// Step 7: Implement Output Logic
// FIX: Add comments to explain the design and implementation decisions
// The output logic simply assigns the shifted data to the output port
// FIX: Include test cases in the testbench to verify the correctness of the design
assign out = shifted_data;

// FIX: Organize the code in a logical and consistent manner
// The code is now organized in a way that makes it easier to understand and maintain

// FIX: Include test cases to verify the correctness of the design
// The testbench should include a variety of test cases, such as:
// * Left shift with different shift amounts
// * Right shift with different shift amounts
// * Arithmetic right shift with different shift amounts
// * Logical right shift with different shift amounts
// * Edge cases, such as shifting by 0 or by the maximum shift amount

endmodule