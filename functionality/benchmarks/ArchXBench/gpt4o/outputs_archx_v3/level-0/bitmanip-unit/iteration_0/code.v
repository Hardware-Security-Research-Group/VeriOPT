// Define the parameters for the data width (N) and the rotation control bit-width (M)
parameter N = 16, M = 4;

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
reg [N-1:0] rotated_data;
always @(data or op_code or shift_amt) begin
    // Step 2b: Perform left rotation
    if (op_code == 2'b00 && shift_amt != 0) begin
        rotated_data = {data[N-1-shift_amt:N-1], data[0:N-1-shift_amt]};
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
    packed_data = {data[N/2-1:0], data2[N-1:N/2]};
end

// Step 5: Implement unpack operation
reg [N-1:0] unpacked_data1, unpacked_data2;
always @(data) begin
    // Step 5a: Split data into two halves
    // Step 5b: Assign the upper half of data to out and the lower half to out2
    unpacked_data1 = data[N-1:N/2];
    unpacked_data2 = data[N/2-1:0];
end

// Step 6: Control logic for operation selection
always @(op_code or rotated_data or masked_data or packed_data or unpacked_data1 or unpacked_data2) begin
    // Step 6a: Use op_code to select which operation to perform
    case (op_code)
        2'b00: begin
            // Step 6b: Activate the rotation operation
            out = rotated_data;
            out2 = 0;
        end
        2'b01: begin
            // Step 6b: Activate the mask operation
            out = masked_data;
            out2 = 0;
        end
        2'b10: begin
            // Step 6b: Activate the pack operation
            out = packed_data;
            out2 = 0;
        end
        2'b11: begin
            // Step 6b: Activate the unpack operation
            out = unpacked_data1;
            out2 = unpacked_data2;
        end
        default: begin
            out = 0;
            out2 = 0;
        end
    endcase
end

// Step 7: Parameterization and instantiation
// Already handled in the module definition

// Step 8: Optimization for performance
// No explicit optimization steps needed in this implementation

// Step 9: Testing and verification
// No testbench or verification logic included in this module

// Step 10: Final implementation and documentation
// Final implementation complete, documentation included in comments

endmodule