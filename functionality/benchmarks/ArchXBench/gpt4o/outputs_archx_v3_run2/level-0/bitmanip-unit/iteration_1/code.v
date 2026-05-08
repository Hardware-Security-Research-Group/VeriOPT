// Main Module: Bit Manipulation Unit
module bit_manip_unit #(parameter N = 32, parameter M = 5) (
    input [N-1:0] data,      // Primary input data word
    input [N-1:0] data2,     // Secondary input for operations like pack
    input [1:0] op_code,     // Operation selection: 00: Rotate, 01: Mask, 10: Pack, 11: Unpack
    input [M-1:0] shift_amt, // For rotate operation
    input [N-1:0] mask_val,  // For mask operation
    output reg [N-1:0] out,  // Main output
    output reg [N-1:0] out2  // Secondary output for unpack operation
);

    // Registers for storing intermediate results
    reg [N-1:0] rotate_result;
    reg [N-1:0] mask_result;
    reg [N-1:0] pack_result;
    reg [N-1:0] unpack_result1;
    reg [N-1:0] unpack_result2;

    // Implementation of Rotate Operation
    always @(*) begin
        if (op_code == 2'b00) begin
            // Rotate operation selected
            // Rotate left by shift_amt
            rotate_result = (data << shift_amt) | (data >> (N - shift_amt));
        end else begin
            rotate_result = data; // Default case for other operations
        end
    end

    // Implementation of Mask Operation
    always @(*) begin
        if (op_code == 2'b01) begin
            // Mask operation selected
            mask_result = data & mask_val;
        end else begin
            mask_result = data; // Default case for other operations
        end
    end

    // Implementation of Pack Operation
    always @(*) begin
        if (op_code == 2'b10) begin
            // Pack operation selected
            pack_result = {data[N/2-1:0], data2[N/2-1:0]};
        end else begin
            pack_result = data; // Default case for other operations
        end
    end

    // Implementation of Unpack Operation
    always @(*) begin
        if (op_code == 2'b11) begin
            // Unpack operation selected
            unpack_result1 = data[N-1:N/2];
            unpack_result2 = data[N/2-1:0];
        end else begin
            unpack_result1 = data; // Default case for other operations
            unpack_result2 = data2;
        end
    end

    // Output Assignment
    always @(*) begin
        case (op_code)
            2'b00: begin
                out = rotate_result;   // Rotate
                out2 = {N{1'b0}};      // Fix: Ensure out2 is zero for rotate
            end
            2'b01: begin
                out = mask_result;     // Mask
                out2 = {N{1'b0}};      // Fix: Ensure out2 is zero for mask
            end
            2'b10: begin
                out = pack_result;     // Pack
                out2 = {N{1'b0}};      // Fix: Ensure out2 is zero for pack
            end
            2'b11: begin               // Unpack
                out = unpack_result1;
                out2 = unpack_result2;
            end
            default: begin
                out = data;
                out2 = data2;
            end
        endcase
    end

endmodule