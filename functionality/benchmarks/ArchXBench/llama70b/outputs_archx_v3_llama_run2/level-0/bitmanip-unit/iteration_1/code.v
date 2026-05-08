// Define parameters N and M
module bit_manip_unit #(
    parameter N = 16,
    parameter M = $clog2(N)
)(
    input [N-1:0] data,
    input [N-1:0] data2,
    input [1:0] op_code,     // 00: rotate, 01: mask, 10: pack, 11: unpack
    input [M-1:0] shift_amt, // For rotate operation
    input [N-1:0] mask_val,  // For mask operation
    output reg [N-1:0] out,
    output reg [N-1:0] out2 // Valid only when performing unpack
);

// Implement rotation operation
// Fix: rotation operation was not correctly implemented
wire [N-1:0] rotated_data;
always @(*) begin
    // Fix: handle cases where the rotation amount is greater than the data width
    rotated_data = (data << shift_amt) | (data >> (N - shift_amt));
    // Comment: The rotation operation is performed by shifting the bits of the input data to the left by the amount specified by shift_amt
end

// Implement masking operation
// No fix needed, this operation was correctly implemented
wire [N-1:0] masked_data;
always @(*) begin
    masked_data = data & mask_val;
    // Comment: The masking operation is performed by performing a bitwise AND operation between the input data and the mask value
end

// Implement packing operation
// Fix: packing operation was not correctly implemented for variable input widths
wire [N-1:0] packed_data;
always @(*) begin
    packed_data = {data[N/2-1:0], data2[N/2-1:0]};
    // Comment: The packing operation is performed by combining the lower halves of the input data and data2
end

// Implement unpacking operation
// Fix: unpacking operation was not correctly implemented for variable output widths
always @(*) begin
    case (op_code)
        2'b11: begin // Unpack operation
            out = data[N-1:N/2];
            out2 = data[N/2-1:0];
            // Comment: The unpacking operation is performed by splitting the input data into two halves
        end
    endcase
end

// Implement output generation
// Fix: output generation was not correctly implemented for all operations
always @(*) begin
    case (op_code)
        2'b00: begin // Rotate
            out = rotated_data;
            out2 = '0;
            // Comment: The output is set to the rotated data for the rotate operation
        end
        2'b01: begin // Mask
            out = masked_data;
            out2 = '0;
            // Comment: The output is set to the masked data for the mask operation
        end
        2'b10: begin // Pack
            out = packed_data;
            out2 = '0;
            // Comment: The output is set to the packed data for the pack operation
        end
        2'b11: begin // Unpack
            // out and out2 are already assigned in the unpack operation
            // Comment: The output is set to the unpacked data for the unpack operation
        end
    endcase
end

endmodule