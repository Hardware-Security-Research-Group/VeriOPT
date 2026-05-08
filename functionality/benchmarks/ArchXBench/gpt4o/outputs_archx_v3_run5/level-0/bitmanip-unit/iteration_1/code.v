module bit_manip_unit #(
    parameter N = 32, // Main data width
    parameter M = 5   // Bit-width for rotation control
)(
    input [N-1:0] data,
    input [N-1:0] data2,
    input [1:0] op_code,     // 00: rotate, 01: mask, 10: pack, 11: unpack
    input [M-1:0] shift_amt, // For rotate operation
    input [N-1:0] mask_val,  // For mask operation
    output reg [N-1:0] out,
    output reg [N-1:0] out2  // Valid only when performing unpack
);

    // Intermediate registers for operations
    reg [N-1:0] rotated_data; 
    reg [N-1:0] masked_data; 
    reg [N-1:0] packed_data; 

    always @* begin
        // Fix: Default assignment to prevent latches and ensure out2 is zero for non-unpack operations
        out2 = 0;

        // Step 2: Implement the Rotate Operation
        if (op_code == 2'b00) begin
            // Substep 2b: Perform left rotation based on shift_amt
            rotated_data = (data << shift_amt) | (data >> (N - shift_amt));
            // Store the result in the rotated_data register
            out = rotated_data;
        end
        // Step 3: Implement the Mask Operation
        else if (op_code == 2'b01) begin
            // Substep 3b: Perform bitwise AND between data and mask_val
            masked_data = data & mask_val;
            // Store the result in the masked_data register
            out = masked_data;
        end
        // Step 4: Implement the Pack Operation
        else if (op_code == 2'b10) begin
            // Substep 4b: Concatenate the lower halves of data and data2
            packed_data = {data[N/2-1:0], data2[N/2-1:0]};
            // Store the result in the packed_data register
            out = packed_data;
        end
        // Step 5: Implement the Unpack Operation
        else if (op_code == 2'b11) begin
            // Substep 5b: Split data into two parts
            out = data[N-1:N/2];   // Assign upper half to out
            out2 = data[N/2-1:0];  // Assign lower half to out2
        end
    end

endmodule