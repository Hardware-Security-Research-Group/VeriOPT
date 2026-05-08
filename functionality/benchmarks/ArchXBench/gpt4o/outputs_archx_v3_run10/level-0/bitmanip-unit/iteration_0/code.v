`timescale 1ns/1ns

// Implement helper modules if needed at the top level

// Main Module Declaration
module bit_manip_unit #(
    parameter N = 16,  // Width of the input data
    parameter M = 4    // Width of the shift amount for rotate operation
)(
    input [N-1:0] data,       // Primary input data word
    input [N-1:0] data2,      // Secondary input for pack operations
    input [1:0] op_code,      // Operation selection: 00=rotate, 01=mask, 10=pack, 11=unpack
    input [M-1:0] shift_amt,  // Shift amount for rotate operation
    input [N-1:0] mask_val,   // Mask value for mask operation
    output reg [N-1:0] out,   // Output of the operation
    output reg [N-1:0] out2   // Secondary output for unpack operation
);

    // Declare internal registers for operation results
    reg [N-1:0] out_temp;
    reg [N-1:0] out2_temp;
    reg [N-1:0] rotate_result;

    // Step 1: Operation Selection based on op_code
    always @(*) begin
        case (op_code)
            2'b00: begin
                // Step 2a: Rotate Operation
                // Left rotate using shift_amt
                rotate_result = (data << shift_amt) | (data >> (N - shift_amt));
                out_temp = rotate_result;
            end
            2'b01: begin
                // Step 2b: Mask Operation
                out_temp = data & mask_val; // Bitwise AND with mask_val
            end
            2'b10: begin
                // Step 2c: Pack Operation
                // Example: Concatenate lower halves of data and data2
                out_temp = {data[N/2-1:0], data2[N/2-1:0]};
            end
            2'b11: begin
                // Step 2d: Unpack Operation
                // Example: Split data into two equal parts
                out_temp = data[N-1:N/2];
                out2_temp = data[N/2-1:0];
            end
            default: begin
                // Default case to handle unexpected op_code
                out_temp = {N{1'b0}};
                out2_temp = {N{1'b0}};
            end
        endcase
    end

    // Step 3: Assign Outputs
    always @(*) begin
        out = out_temp;
        if (op_code == 2'b11) begin
            // Assign out2 only for unpack operation
            out2 = out2_temp;
        end else begin
            out2 = {N{1'b0}}; // Zero out when not in unpack mode
        end
    end

endmodule