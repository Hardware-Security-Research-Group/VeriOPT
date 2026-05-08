module bit_manip_unit #(
    parameter N = 32, // Data width
    parameter M = 5   // Shift amount width, assuming log2(N) for rotation
)(
    input [N-1:0] data,
    input [N-1:0] data2,
    input [1:0] op_code,     // 00: rotate, 01: mask, 10: pack, 11: unpack
    input [M-1:0] shift_amt, // For rotate operation
    input [N-1:0] mask_val,  // For mask operation
    output reg [N-1:0] out,
    output reg [N-1:0] out2  // Valid only when performing unpack
);

    // Intermediate wires for operation results
    wire [N-1:0] rotate_out;
    wire [N-1:0] mask_out;
    wire [N-1:0] pack_out;
    wire [N-1:0] unpack_out1;
    wire [N-1:0] unpack_out2;

    // Step 2: Rotate Operation
    // Substep 2a and 2b: Implement rotation logic
    assign rotate_out = (shift_amt < N) ? 
                        ((data << shift_amt) | (data >> (N - shift_amt))) : 
                        data;

    // Step 3: Mask Operation
    // Substep 3a and 3b: Implement bitwise AND with mask_val
    assign mask_out = data & mask_val;

    // Step 4: Pack Operation
    // Substep 4a and 4b: Define packing of data and data2
    assign pack_out = {data[N/2-1:0], data2[N/2-1:0]}; // Concatenating lower halves

    // Step 5: Unpack Operation
    // Substep 5a and 5b: Define splitting of data into out and out2
    assign unpack_out1 = data[N-1:N/2]; // Upper half
    assign unpack_out2 = data[N/2-1:0]; // Lower half

    // Step 6: Output Assignment
    // Substep 6a and 6b: Use case statement to assign operation results
    always @(*) begin
        case (op_code)
            2'b00: begin
                out = rotate_out;
                out2 = {N{1'b0}}; // out2 is irrelevant for rotate
            end
            2'b01: begin
                out = mask_out;
                out2 = {N{1'b0}}; // out2 is irrelevant for mask
            end
            2'b10: begin
                out = pack_out;
                out2 = {N{1'b0}}; // out2 is irrelevant for pack
            end
            2'b11: begin
                out = unpack_out1;
                out2 = unpack_out2;
            end
            default: begin
                out = {N{1'b0}};
                out2 = {N{1'b0}};
            end
        endcase
    end

endmodule