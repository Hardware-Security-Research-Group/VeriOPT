// Define the module bit_manip_unit with input and output ports
module bit_manip_unit(
    parameter N = 16, // Data width
    parameter M = $clog2(N+1),  // Shift amount width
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
    // Perform left rotation, considering M for shift amount
    // Fix: Explicitly handle the case where shift_amt is greater than N-1
    // Fix: Use local parameter to define data width
    localparam DATA_WIDTH = N;
    if (shift_amt >= DATA_WIDTH) begin
        rotate_out = data;
    end else begin
        rotate_out = (data << (shift_amt % DATA_WIDTH)) | (data >> ((DATA_WIDTH - (shift_amt % DATA_WIDTH))));
    end
end

// Step 3: Implement the Mask Operation
// Step 3.1: Bitwise AND Operation
reg [N-1:0] mask_out;
always @(data, mask_val) begin
    // Fix: Check if mask_val is all zeros and produce an output of all zeros
    if (mask_val == 0) begin
        mask_out = 0;
    end else begin
        mask_out = data & mask_val;
    end
end

// Step 4: Implement the Pack Operation
// Step 4.1: Combining Data
reg [N-1:0] pack_out;
always @(data, data2) begin
    // Fix: Produce an output of all zeros when data2 is all zeros
    if (data2 == 0) begin
        pack_out = 0;
    end else begin
        // Pack data and data2 into a single word
        // Fix: Use local parameter to define data width
        localparam HALF = N/2;
        pack_out = { data[HALF-1:0], data2[HALF-1:0] };
    end
end

// Step 5: Implement the Unpack Operation
// Step 5.1: Splitting Data
reg [N-1:0] unpack_out1, unpack_out2;
always @(data) begin
    // Split data into two separate words
    // Fix: Use local parameter to define data width
    localparam HALF = N/2;
    unpack_out1 = data[N-1:HALF];
    unpack_out2 = data[HALF-1:0];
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
            // Fix: Handle default case by producing an output of all zeros
            out = 'd0;
            out2 = 'd0;
        end
    endcase
end

endmodule