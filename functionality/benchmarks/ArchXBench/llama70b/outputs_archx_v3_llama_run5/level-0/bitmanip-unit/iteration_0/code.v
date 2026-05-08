// Step 1: Define Parameters and Signals
module bit_manip_unit #(
    parameter N = 16,  // Main data width
    parameter M = 4    // Required bit-width for rotation control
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
    // Implement left rotation
    if (shift_amt == 0) begin
        rot_out = data;
    end else begin
        rot_out = {data[N-1], data[N-2:0]};
    end
    // Implement right rotation (not required in this case)
end

// Step 3: Implement Mask Operation
reg [N-1:0] mask_out;
always @(data or mask_val) begin
    // Perform bitwise AND between input data and mask_val
    mask_out = data & mask_val;
end

// Step 4: Implement Pack Operation
reg [N-1:0] pack_out;
always @(data or data2) begin
    // Combine lower portions of 'data' and 'data2' into a single word
    pack_out = {data[N/2-1:0], data2[N/2-1:0]};
end

// Step 5: Implement Unpack Operation
reg [N-1:0] unpack_out1;
reg [N-1:0] unpack_out2;
always @(data) begin
    // Split input 'data' into two separate outputs
    unpack_out1 = data[N-1:N/2];
    unpack_out2 = data[N/2-1:0];
end

// Step 6: Implement Op_Code Decoder
always @(op_code) begin
    case (op_code)
        2'b00: begin  // Rotate operation
            out = rot_out;
        end
        2'b01: begin  // Mask operation
            out = mask_out;
        end
        2'b10: begin  // Pack operation
            out = pack_out;
        end
        2'b11: begin  // Unpack operation
            out = unpack_out1;
            out2 = unpack_out2;
        end
    endcase
end

// Step 7: Implement Control Logic
always @(op_code or data or data2 or shift_amt or mask_val) begin
    // Control signals to manage flow of data through operations
    case (op_code)
        2'b00: begin  // Rotate operation
            // Enable rotate operation
        end
        2'b01: begin  // Mask operation
            // Enable mask operation
        end
        2'b10: begin  // Pack operation
            // Enable pack operation
        end
        2'b11: begin  // Unpack operation
            // Enable unpack operation
        end
    endcase
end

// Step 8: Optimize Design for Minimal Propagation Delay
// Analyze design to identify potential bottlenecks and optimize implementation
// Use techniques such as pipelining, parallel processing, or clock gating to improve performance

endmodule