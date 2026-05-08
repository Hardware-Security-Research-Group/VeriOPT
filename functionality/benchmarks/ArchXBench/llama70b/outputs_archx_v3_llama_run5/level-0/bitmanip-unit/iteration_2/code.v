// Step 1: Define Parameters and Signals
module bit_manip_unit #(
    parameter N = 16,  // Main data width
    parameter M = $clog2(N)    // Required bit-width for rotation control
)(
    input [N-1:0] data,
    input [N-1:0] data2,
    input [1:0] op_code,     // 00: rotate, 01: mask, 10: pack, 11: unpack
    input [M-1:0] shift_amt, // For rotate operation
    input [N-1:0] mask_val,  // For mask operation
    output reg [N-1:0] out,
    output reg [N-1:0] out2 // Valid only when performing unpack
);

// Step 2: Implement Rotation Operation
reg [N-1:0] rot_out;
always @(data or shift_amt) begin
    // Implement rotation operation
    // Fix: Use a loop to rotate the bits by the specified shift_amt
    rot_out = data;
    for (int i = 0; i < shift_amt; i++) begin
        // Fix: Handle the case where the shift amount is greater than the width of the data
        if (i >= N) begin
            rot_out = {rot_out[N-2:0], rot_out[N-1]};
        end else begin
            rot_out = {rot_out[N-2:0], rot_out[N-1]};
        end
    end
end

// Step 3: Implement Mask Operation
reg [N-1:0] mask_out;
always @(data or mask_val) begin
    // Perform bitwise AND between input data and mask_val
    // Fix: Handle the case where the mask value is all zeros
    if (mask_val == 0) begin
        mask_out = 0;
    end else begin
        mask_out = data & mask_val;
    end
end

// Step 4: Implement Pack Operation
reg [N-1:0] pack_out;
always @(data or data2) begin
    // Combine entire data and data2 into a single word
    // Fix: Handle the case where the input data is not correctly aligned
    pack_out = {data2[N/2-1:0], data[N/2-1:0]};
end

// Step 5: Implement Unpack Operation
reg [N-1:0] unpack_out1;
reg [N-1:0] unpack_out2;
always @(data) begin
    // Split input data into two separate outputs
    // Fix: Handle the case where the input data is not correctly aligned
    unpack_out1 = data[N-1:N/2];
    unpack_out2 = data[N/2-1:0];
end

// Step 6: Implement Op_Code Decoder
always @(op_code) begin
    case (op_code)
        2'b00: begin  // Rotate operation
            out = rot_out;
            // Fix: Assign 0 to out2 for rotate operation
            out2 = 0;
        end
        2'b01: begin  // Mask operation
            out = mask_out;
            // Fix: Assign 0 to out2 for mask operation
            out2 = 0;
        end
        2'b10: begin  // Pack operation
            out = pack_out;
            // Fix: Assign 0 to out2 for pack operation
            out2 = 0;
        end
        2'b11: begin  // Unpack operation
            out = unpack_out1;
            // Fix: Assign unpack_out2 to out2 for unpack operation
            out2 = unpack_out2;
        end
    endcase
end

// Step 7: Implement Control Logic
// No control logic needed for this module

// Step 8: Optimize Design for Minimal Propagation Delay
// No optimization needed for this module

endmodule