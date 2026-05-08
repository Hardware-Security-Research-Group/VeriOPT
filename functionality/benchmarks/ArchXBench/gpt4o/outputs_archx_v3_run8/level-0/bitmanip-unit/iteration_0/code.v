// Bit Manipulation Unit Verilog Implementation
module bit_manip_unit #(
    parameter N = 32,  // Width of the data inputs and outputs
    parameter M = $clog2(N)  // Width for the shift amount in rotate operations
)(
    input [N-1:0] data,      // Primary input data word
    input [N-1:0] data2,     // Secondary input data word for pack operation
    input [1:0] op_code,     // Operation selection: 00: rotate, 01: mask, 10: pack, 11: unpack
    input [M-1:0] shift_amt, // Shift amount for rotate operation
    input [N-1:0] mask_val,  // Mask value for mask operation
    output reg [N-1:0] out,  // Output for manipulated data
    output reg [N-1:0] out2  // Secondary output for unpack operation
);

    // Step 2: Operation Selection Logic
    always @(*) begin
        case (op_code)
            2'b00: begin
                // Step 3: Rotate Operation
                // Perform left rotate operation on 'data' by 'shift_amt' positions
                out = (data << shift_amt) | (data >> (N - shift_amt));
                out2 = 0;  // Not used in rotate operation
            end

            2'b01: begin
                // Step 4: Mask Operation
                // Perform bitwise AND between 'data' and 'mask_val'
                out = data & mask_val;
                out2 = 0;  // Not used in mask operation
            end

            2'b10: begin
                // Step 5: Pack Operation
                // Concatenate lower half of 'data' and lower half of 'data2'
                out = {data[N/2-1:0], data2[N/2-1:0]};
                out2 = 0;  // Not used in pack operation
            end

            2'b11: begin
                // Step 6: Unpack Operation
                // Split 'data' into two equal halves
                out = data[N-1:N/2];
                out2 = data[N/2-1:0];
            end

            default: begin
                // Default case to handle unexpected op_code values
                out = 0;
                out2 = 0;
            end
        endcase
    end

endmodule