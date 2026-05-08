module bit_manip_unit #(parameter N = 16, parameter M = 4)(
    input [N-1:0] data,
    input [N-1:0] data2,
    input [1:0] op_code,     // 00: rotate, 01: mask, 10: pack, 11: unpack
    input [M-1:0] shift_amt, // For rotate operation
    input [N-1:0] mask_val,  // For mask operation
    output reg [N-1:0] out,
    output reg [N-1:0] out2  // Used only when performing unpack
);

    // Fix: Use always block to handle variable shifts
    always @(*) begin
        // Initialize outputs
        out = {N{1'b0}};
        out2 = {N{1'b0}};
        
        // Perform operations based on op_code
        case (op_code)
            2'b00: begin // Rotate operation
                // Handle rotation using procedural logic
                if (shift_amt == 0) begin
                    out = data;
                end else begin
                    out = (data << shift_amt) | (data >> (N - shift_amt));
                end
            end
            2'b01: begin // Mask operation
                // Apply bitwise AND with mask_val
                out = data & mask_val;
            end
            2'b10: begin // Pack operation
                // Concatenate lower halves of data and data2
                out = {data[N/2-1:0], data2[N/2-1:0]};
            end
            2'b11: begin // Unpack operation
                // Split data into two parts
                out = data[N-1:N/2];
                out2 = data[N/2-1:0];
            end
            default: begin
                out = {N{1'b0}};
                out2 = {N{1'b0}};
            end
        endcase
    end

endmodule