// Step 1: Define the Parameters and Signals
module bit_manip_unit(
    parameter N = 16, // Data width
    parameter M = 4,  // Shift amount width
    input [N-1:0] data,
    input [N-1:0] data2,
    input [1:0] op_code,     // 00: rotate, 01: mask, 10: pack, 11: unpack
    input [M-1:0] shift_amt, // For rotate operation
    input [N-1:0] mask_val,  // For mask operation
    output reg [N-1:0] out,
    output reg [N-1:0] out2 // Valid only when performing unpack
);

// Step 2: Implement the Rotate Operation
// Step 2.1: Left and Right Rotation Logic
reg [N-1:0] rotate_out;
always @(data, shift_amt) begin
    // Perform left rotation
    rotate_out = (data << shift_amt) | (data >> (N - shift_amt));
end

// Step 3: Implement the Mask Operation
// Step 3.1: Bitwise AND Operation
reg [N-1:0] mask_out;
always @(data, mask_val) begin
    mask_out = data & mask_val;
end

// Step 4: Implement the Pack Operation
// Step 4.1: Combining Data
reg [N-1:0] pack_out;
always @(data, data2) begin
    // Pack data and data2 into a single word
    pack_out = {data[N/2-1:0], data2[N/2-1:0]};
end

// Step 5: Implement the Unpack Operation
// Step 5.1: Splitting Data
reg [N-1:0] unpack_out1, unpack_out2;
always @(data) begin
    // Split data into two separate words
    unpack_out1 = data[N-1:N/2];
    unpack_out2 = data[N/2-1:0];
end

// Step 6: Implement the Control Logic
// Step 6.1: Opcode Decoder
always @(op_code, rotate_out, mask_out, pack_out, unpack_out1, unpack_out2) begin
    case(op_code)
        2'b00: begin // Rotate
            out = rotate_out;
            out2 = 'd0; // Not used in rotate operation
        end
        2'b01: begin // Mask
            out = mask_out;
            out2 = 'd0; // Not used in mask operation
        end
        2'b10: begin // Pack
            out = pack_out;
            out2 = 'd0; // Not used in pack operation
        end
        2'b11: begin // Unpack
            out = unpack_out1;
            out2 = unpack_out2;
        end
        default: begin
            out = 'd0;
            out2 = 'd0;
        end
    endcase
end

endmodule