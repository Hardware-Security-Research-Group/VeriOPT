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

// Step 2: Implement Rotation Operation
// Determine the rotation direction (left or right) based on additional control bits or design conventions
// For simplicity, we will assume left rotation for this example
wire [N-1:0] rotated_data;
always @(*) begin
    // Handle cases where the rotation amount is greater than the data width
    if (shift_amt >= N) begin
        rotated_data = data;
    end else begin
        // Perform rotation using shifts and concatenations
        rotated_data = {data[N-1-shift_amt:N-1], data[0:N-1-shift_amt-1]};
    end
end

// Step 3: Implement Masking Operation
// Perform a bitwise AND operation between the input data and the mask value
wire [N-1:0] masked_data;
always @(*) begin
    masked_data = data & mask_val;
end

// Step 4: Implement Packing Operation
// Combine the lower portions of `data` and `data2` into a single word
wire [N-1:0] packed_data;
always @(*) begin
    packed_data = {data[N/2-1:0], data2[N/2-1:0]};
end

// Step 5: Implement Unpacking Operation
// Split the input `data` into two separate outputs, `out` and `out2`
wire [N/2-1:0] unpacked_data1;
wire [N/2-1:0] unpacked_data2;
always @(*) begin
    unpacked_data1 = data[N-1:N/2];
    unpacked_data2 = data[N/2-1:0];
end

// Step 6: Implement Output Generation
// Generate the output `out` based on the selected operation
// Generate the output `out2` only when the unpack operation is performed
always @(*) begin
    case (op_code)
        2'b00: begin // Rotate
            out = rotated_data;
            out2 = '0;
        end
        2'b01: begin // Mask
            out = masked_data;
            out2 = '0;
        end
        2'b10: begin // Pack
            out = packed_data;
            out2 = '0;
        end
        2'b11: begin // Unpack
            out = {unpacked_data1, {N/2{1'b0}}};
            out2 = {unpacked_data2, {N/2{1'b0}}};
        end
    endcase
end

// Step 7: Optimize Design for Minimal Propagation Delay
// Use combinational logic to minimize propagation delay
// No additional code needed for this step

// Step 8: Add Control Logic
// Add control logic to select the operation based on the op_code
// No additional code needed for this step, as it is already handled in Step 6

// Step 9: Test and Verify the Design
// Test the design with various input scenarios to ensure correct functionality
// Verify that the design meets the specified timing requirements and constraints
// No additional code needed for this step, as it is handled during simulation and verification

endmodule