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

    // Step 2: Rotate Operation
    reg [N-1:0] temp_rotate; // Intermediate result for rotate operation
    
    always @(*) begin
        case (op_code)
            2'b00: begin // Rotate operation
                // Substep 2a: Optional - Determine left or right rotate
                // Substep 2b: Perform the rotation using bitwise operations
                temp_rotate = (data << shift_amt) | (data >> (N-shift_amt));
                // Substep 6a: Assign result to `out`
                out = temp_rotate;
            end
            
            2'b01: begin // Mask operation
                // Step 3: Mask Operation
                // Substep 3a: Perform bitwise AND and store result in `temp_mask`
                out = data & mask_val;
            end
            
            2'b10: begin // Pack operation
                // Step 4: Pack Operation
                // Substep 4a: Define bit positions for packing
                // Substep 4b: Concatenate bits from `data` and `data2`
                out = {data[N/2-1:0], data2[N/2-1:0]};
            end
            
            2'b11: begin // Unpack operation
                // Step 5: Unpack Operation
                // Substep 5a: Define partitioning scheme
                // Substep 5b: Assign partitioned bits to `unpacked_data1` and `unpacked_data2`
                out = data[N-1:N/2];
                out2 = data[N/2-1:0];
            end
            
            default: begin
                out = 0;
                out2 = 0;
            end
        endcase
    end

endmodule