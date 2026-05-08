// Verilog Code for Bit Manipulation Unit

module bit_manip_unit #(
    parameter N = 8,  // Bit width of the input data
    parameter M = 3   // Bit width for shift amount, assuming N is up to 8 bits
)(
    input [N-1:0] data,
    input [N-1:0] data2,
    input [1:0] op_code,     // 00: rotate, 01: mask, 10: pack, 11: unpack
    input [M-1:0] shift_amt, // For rotate operation
    input [N-1:0] mask_val,  // For mask operation
    output reg [N-1:0] out,
    output reg [N-1:0] out2  // Valid only when performing unpack
);

    // Step 2: Operation Selection Logic
    always @(*) begin
        case (op_code)
            // Step 3: Rotate Operation (op_code = 00)
            2'b00: begin
                // Substep 3a: Rotate left (for demonstration, assuming left rotation)
                // Substep 3b: Implementing rotation logic
                out = (data << shift_amt) | (data >> (N - shift_amt));
                out2 = 0; // Not used in rotate
            end

            // Step 4: Mask Operation (op_code = 01)
            2'b01: begin
                // Substep 4a: Perform bitwise AND with mask_val
                out = data & mask_val;
                out2 = 0; // Not used in mask
            end

            // Step 5: Pack Operation (op_code = 10)
            2'b10: begin
                // Substep 5a: Concatenate lower half of data and data2 as an example
                out = {data[N/2-1:0], data2[N/2-1:0]};
                out2 = 0; // Not used in pack
            end

            // Step 6: Unpack Operation (op_code = 11)
            2'b11: begin
                // Substep 6a: Define partitioning for unpacking
                out = data[N/2-1:0];     // Lower half
                out2 = data[N-1:N/2];    // Upper half
            end

            default: begin
                out = 0;
                out2 = 0;
            end
        endcase
    end

endmodule