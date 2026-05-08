// Define the parameters for the data width (N) 
parameter N = 16;
// Calculate M based on N
localparam M = $clog2(N); // Fix: Calculate M based on N

// Define the bit_manip_unit module
module bit_manip_unit(
    input [N-1:0] data,
    input [N-1:0] data2,
    input [1:0] op_code,     // 00: rotate, 01: mask, 10: pack, 11: unpack
    input [M-1:0] shift_amt, // For rotate operation
    input [N-1:0] mask_val,  // For mask operation
    output reg [N-1:0] out,
    output reg [N-1:0] out2 // Valid only when performing unpack
);

// Step 1: Define parameters and inputs/outputs
// Parameters and inputs/outputs already defined above

// Step 2: Implement rotation operation
// Step 2a: Determine the direction of rotation
// Assume the most significant bit of op_code (when op_code is 00) determines the direction (0 for left, 1 for right)
// Fix: Implement both left and right rotations based on an additional control bit or design convention
reg [N-1:0] rotated_data;
always @(data or op_code or shift_amt) begin
    // Step 2b: Perform rotation
    if (op_code == 2'b00) begin
        if (shift_amt != 0) begin
            // Perform left rotation
            rotated_data = {data[N-1-shift_amt:N-1], data[0:N-1-shift_amt]};
        end else begin
            rotated_data = data;
        end
    end else if (op_code == 2'b01) begin
        if (shift_amt != 0) begin
            // Perform right rotation
            rotated_data = {data[shift_amt-1:0], data[N-1:shift_amt]};
        end else begin
            rotated_data = data;
        end
    end else begin
        rotated_data = data;
    end
end

// Step 3: Implement mask operation
reg [N-1:0] masked_data;
always @(data or mask_val) begin
    // Step 3a: Perform bitwise AND operation
    masked_data = data & mask_val;
end

// Step 4: Implement pack operation
reg [N-1:0] packed_data;
always @(data or data2) begin
    // Step 4a: Divide data and data2 into two halves
    // Step 4b: Concatenate the lower half of data2 with the upper half of data
    // Fix: Simplify pack operation logic
    packed_data = {data[N/2-1:0], data2[N-1:N/2]};
end

// Step 5: Implement unpack operation
reg [N-1:0] unpacked_data1, unpacked_data2;
always @(data) begin
    // Step 5a: Split data into two halves
    unpacked_data1 = data[N-1:N/2];
    unpacked_data2 = data[N/2-1:0];
end

// Step 6: Assign outputs based on op_code
always @(op_code or rotated_data or masked_data or packed_data or unpacked_data1 or unpacked_data2) begin
    // Fix: Implement output assignment logic based on op_code
    case (op_code)
        2'b00: begin
            out = rotated_data;
            out2 = 0;
        end
        2'b01: begin
            out = masked_data;
            out2 = 0;
        end
        2'b10: begin
            out = packed_data;
            out2 = 0;
        end
        2'b11: begin
            out = unpacked_data1;
            out2 = unpacked_data2;
        end
        default: begin
            out = 0;
            out2 = 0;
        end
    endcase
end

endmodule