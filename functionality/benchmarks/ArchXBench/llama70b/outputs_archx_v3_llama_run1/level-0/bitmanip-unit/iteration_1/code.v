// Step 1: Define Parameters and Module Declaration
module bit_manip_unit(
    input [N-1:0] data,
    input [N-1:0] data2,
    input [1:0] op_code,     // 00: rotate, 01: mask, 10: pack, 11: unpack
    input [M-1:0] shift_amt, // For rotate operation
    input [N-1:0] mask_val,  // For mask operation
    output reg [N-1:0] out,
    output reg [N-1:0] out2 // Valid only when performing unpack
);

// Define parameters for data width (N) and shift amount width (M)
parameter N = 16;
parameter M = $clog2(N);

// Step 2: Implement Rotate Operation
// Determine the direction of rotation (left or right) based on additional control bits or design conventions
// For this example, we'll assume left rotation if shift_amt is positive, and right rotation otherwise
reg [N-1:0] rotated_data;
always @(*) begin
    // Fix: Handle cases where shift_amt is negative
    // Fix: Use bitwise left shift and right shift operators to perform rotation
    if (shift_amt < 0) begin
        // Fix: Perform right rotation for negative shift_amt
        rotated_data = (data >> (-shift_amt)) | (data << (N + shift_amt));
    end else if (shift_amt >= N) begin
        rotated_data = data; // No rotation if shift_amt is greater than or equal to N
    end else begin
        // Fix: Perform left rotation for positive shift_amt
        rotated_data = (data << shift_amt) | (data >> (N - shift_amt));
    end
end

// Step 3: Implement Mask Operation
// Perform a bitwise AND operation between the input data and the mask value
reg [N-1:0] masked_data;
always @(*) begin
    masked_data = data & mask_val;
end

// Step 4: Implement Pack Operation
// Define the packing scheme to combine the lower portions of 'data' and 'data2' into a single word
reg [N-1:0] packed_data;
always @(*) begin
    packed_data = {data[N/2-1:0], data2[N/2-1:0]};
end

// Step 5: Implement Unpack Operation
// Define the unpacking scheme to split the input 'data' into two separate outputs, 'out' and 'out2'
reg [N/2-1:0] unpacked_data1;
reg [N/2-1:0] unpacked_data2;
always @(*) begin
    unpacked_data1 = data[N-1:N/2];
    unpacked_data2 = data[N/2-1:0];
end

// Step 6: Implement Control Logic
// Use the 'op_code' input to select the desired operation
reg [N-1:0] operation_output;
always @(*) begin
    case (op_code)
        2'b00: operation_output = rotated_data; // Rotate operation
        2'b01: operation_output = masked_data; // Mask operation
        2'b10: operation_output = packed_data; // Pack operation
        2'b11: begin // Unpack operation
            out = {N/2{1'b0}} | unpacked_data1;
            out2 = {N/2{1'b0}} | unpacked_data2;
        end
        default: operation_output = data; // Default to input data
    endcase
end

// Step 7: Implement Output Logic
// Assign the output of the selected operation to the 'out' signal
always @(*) begin
    if (op_code == 2'b11) begin
        // Unpack operation, 'out' and 'out2' are assigned separately
    end else begin
        out = operation_output;
        out2 = {N{1'b0}};
    end
end

// Step 8: Optimize the Design
// Minimize propagation delay and optimize the design for minimal area and power overhead
// This is an ongoing process and may require additional optimization steps based on synthesis results

// Step 9: Add Parameterization
// Make the module fully parameterized to allow adjustment of the main data width (N) and the required bit-width for rotation control (M)
// This is already implemented in the module declaration

// Step 10: Test and Verify
// Write testbenches to verify the correctness of the BMU for all operations and input combinations
// This step is not included in this code, but should be performed separately

endmodule