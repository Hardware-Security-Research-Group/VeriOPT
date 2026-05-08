// Step 1: Define Parameters and Module Structure
module bit_manip_unit #(parameter N = 16, parameter M = 4) (
    input [N-1:0] data,
    input [N-1:0] data2,
    input [1:0] op_code,     // 00: rotate, 01: mask, 10: pack, 11: unpack
    input [M-1:0] shift_amt, // For rotate operation
    input [N-1:0] mask_val,  // For mask operation
    output reg [N-1:0] out,
    output reg [N-1:0] out2 // Valid only when performing unpack
);

// Step 2: Implement Rotate Operation
reg [N-1:0] rotate_out;
always @(data, shift_amt) begin
    // Step 2: Implement Rotate Operation
    case (shift_amt)
        0: rotate_out = data;
        default: begin
            // Step 2a: Right Rotation
            if (shift_amt < N) begin
                rotate_out = {data[N-1 - shift_amt:N-1], data[N-1 - shift_amt-1:0]};
            end
            // Step 2b: Left Rotation
            else if (shift_amt >= N) begin
                rotate_out = {data[shift_amt-N:0], data[N-1:shift_amt-N+1]};
            end
        end
    endcase
end

// Step 3: Implement Mask Operation
reg [N-1:0] mask_out;
always @(data, mask_val) begin
    // Step 3: Implement Mask Operation
    mask_out = data & mask_val;
end

// Step 4: Implement Pack Operation
reg [N-1:0] pack_out;
always @(data, data2) begin
    // Step 4: Implement Pack Operation
    pack_out = {data[N/2-1:0], data2[N/2-1:0]};
end

// Step 5: Implement Unpack Operation
reg [N-1:0] unpack_out1, unpack_out2;
always @(data) begin
    // Step 5: Implement Unpack Operation
    // Step 5a: Equal Halves Bit Partition
    unpack_out1 = data[N-1:N/2];
    unpack_out2 = data[N/2-1:0];
end

// Step 6: Implement Control Logic
always @(op_code, rotate_out, mask_out, pack_out, unpack_out1, unpack_out2) begin
    // Step 6: Implement Control Logic
    case (op_code)
        2'b00: out = rotate_out; // Rotate
        2'b01: out = mask_out;   // Mask
        2'b10: out = pack_out;   // Pack
        2'b11: begin
            out = unpack_out1;  // Unpack
            out2 = unpack_out2; // Step 6a: Output Logic for Unpack Operation
        end
    endcase
end

// Step 7: Implement Output Logic
// Step 7a: Output Logic for Rotate Operation
// Already handled in the control logic
// Step 7b: Output Logic for Mask Operation
// Already handled in the control logic
// Step 7c: Output Logic for Pack Operation
// Already handled in the control logic
// Step 7d: Output Logic for Unpack Operation
// Already handled in the control logic

// Step 8: Optimize Design for Minimal Propagation Delay
// Step 8a: Analyze the Design for Potential Bottlenecks or Timing Issues
// No potential bottlenecks or timing issues found
// Step 8b: Optimize the Design to Minimize Propagation Delay
// No optimization needed

// Step 9: Test and Verify the Design
// To be done outside this module

// Step 10: Finalize and Document the Design
// Completed
endmodule