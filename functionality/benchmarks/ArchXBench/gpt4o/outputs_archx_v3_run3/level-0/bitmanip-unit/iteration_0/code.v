module bit_manip_unit #(parameter N = 16, parameter M = 4)(
    input [N-1:0] data,
    input [N-1:0] data2,
    input [1:0] op_code,     // 00: rotate, 01: mask, 10: pack, 11: unpack
    input [M-1:0] shift_amt, // For rotate operation
    input [N-1:0] mask_val,  // For mask operation
    output reg [N-1:0] out,
    output reg [N-1:0] out2  // Used only when performing unpack
);

    // Step 2: Operation Selection - decode operation based on op_code
    wire [N-1:0] rotated_data;
    wire [N-1:0] masked_data;
    wire [N-1:0] packed_data;
    wire [N-1:0] unpacked_data1;
    wire [N-1:0] unpacked_data2;

    // Step 3: Rotate Operation
    // Perform rotation based on shift_amt
    assign rotated_data = (op_code == 2'b00) ? 
                          ((shift_amt == 0) ? data : 
                           (shift_amt < N) ? {data[N-shift_amt-1:0], data[N-1:N-shift_amt]} : 
                           {data[N-1:N-shift_amt], data[N-shift_amt-1:0]}) : {N{1'b0}};

    // Step 4: Mask Operation
    // Perform bitwise AND with mask_val
    assign masked_data = (op_code == 2'b01) ? (data & mask_val) : {N{1'b0}};

    // Step 5: Pack Operation
    // Concatenate data and data2
    assign packed_data = (op_code == 2'b10) ? {data[N/2-1:0], data2[N/2-1:0]} : {N{1'b0}};

    // Step 6: Unpack Operation
    // Split data into two parts
    assign unpacked_data1 = (op_code == 2'b11) ? data[N-1:N/2] : {N{1'b0}};
    assign unpacked_data2 = (op_code == 2'b11) ? data[N/2-1:0] : {N{1'b0}};

    // Step 7: Output Assignment
    always @(*) begin
        case (op_code)
            2'b00: begin
                out = rotated_data;
                out2 = {N{1'b0}};
            end
            2'b01: begin
                out = masked_data;
                out2 = {N{1'b0}};
            end
            2'b10: begin
                out = packed_data;
                out2 = {N{1'b0}};
            end
            2'b11: begin
                out = unpacked_data1;
                out2 = unpacked_data2;
            end
            default: begin
                out = {N{1'b0}};
                out2 = {N{1'b0}};
            end
        endcase
    end

endmodule