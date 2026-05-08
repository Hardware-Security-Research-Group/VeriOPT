module bit_manip_unit #(
    parameter N = 32, // Width of the input data
    parameter M = 5   // Width of the shift amount, typically log2(N)
)(
    input [N-1:0] data,
    input [N-1:0] data2,
    input [1:0] op_code,     // 00: rotate, 01: mask, 10: pack, 11: unpack
    input [M-1:0] shift_amt, // For rotate operation
    input [N-1:0] mask_val,  // For mask operation
    output reg [N-1:0] out,
    output reg [N-1:0] out2  // Valid only when performing unpack
);

    // Intermediate result for rotate operation
    reg [N-1:0] temp_rotate;

    always @(*) begin
        // Initialize out2 to zero for all operations except unpack
        out2 = 0;

        case (op_code)
            2'b00: begin // Rotate operation
                // Perform the rotation using bitwise operations
                temp_rotate = (data << shift_amt) | (data >> (N-shift_amt));
                // Assign result to `out`
                out = temp_rotate;
            end
            
            2'b01: begin // Mask operation
                // Perform bitwise AND and assign result to `out`
                out = data & mask_val;
            end
            
            2'b10: begin // Pack operation
                // Concatenate bits from `data` and `data2` and assign to `out`
                out = {data[N/2-1:0], data2[N/2-1:0]};
            end
            
            2'b11: begin // Unpack operation
                // Assign partitioned bits to `out` and `out2`
                out = data[N-1:N/2];
                out2 = data[N/2-1:0]; // Only assign out2 for unpack operation
            end
            
            default: begin
                out = 0;
                out2 = 0;
            end
        endcase
    end

endmodule