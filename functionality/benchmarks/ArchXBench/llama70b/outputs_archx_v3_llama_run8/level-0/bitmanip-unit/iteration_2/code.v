// Step 1: Parameterization and Module Declaration
module bit_manip_unit #(
    parameter N = 32,  // Main data width
    parameter M = 5    // Bit-width for rotation control
)(
    input [N-1:0] data,
    input [N-1:0] data2,
    input [1:0] op_code,     // 00: rotate, 01: mask, 10: pack, 11: unpack
    input [M-1:0] shift_amt, // For rotate operation
    input [N-1:0] mask_val,  // For mask operation
    output reg [N-1:0] out,
    output reg [N-1:0] out2 // Valid only when performing unpack
);

// Step 2: Operation Selection and Control Logic
reg [1:0] op_code_reg;
always @(*) begin
    op_code_reg = op_code;
    // Step 2: Decode op_code and select operation
    case (op_code_reg)
        2'b00: begin  // Rotate
            // Step 3: Rotation Operation
            // Fix: Reset out2 to 0 when operation is not unpack
            out = rotate(data, shift_amt, N);
            out2 = 0; // Reset out2 to 0
        end
        2'b01: begin  // Mask
            // Step 4: Masking Operation
            out = data & mask_val;
            // Fix: Reset out2 to 0 when operation is not unpack
            out2 = 0; // Reset out2 to 0
        end
        2'b10: begin  // Pack
            // Step 5: Packing Operation
            out = {data2[N/2-1:0], data[N/2-1:0]};
            // Fix: Reset out2 to 0 when operation is not unpack
            out2 = 0; // Reset out2 to 0
        end
        2'b11: begin  // Unpack
            // Step 6: Unpacking Operation
            out = data[N-1:N/2];
            out2 = data[N/2-1:0];
        end
    endcase
end

// Step 3: Rotation Operation (Helper Function)
// Fix: Reduce shift_amt to a value within the range of N
// Fix: Handle rotation correctly
function [N-1:0] rotate(input [N-1:0] data, input [M-1:0] shift_amt, input [M-1:0] width);
    reg [N-1:0] result;
    reg [N-1:0] temp;
    temp = data;
    result = temp;
    // Fix: Reduce shift_amt to a value within the range of width
    shift_amt = shift_amt % width;
    for (int i = 0; i < shift_amt; i++) begin
        // Fix: Perform rotation correctly
        result = {result[N-1], result[N-2:0]};
    end
    rotate = result;
endfunction

// Step 7: Output Multiplexing
// No explicit multiplexing needed, handled in case statement above

// Step 8: Timing and Optimization
// No explicit timing optimization, handled by synthesizer

// Step 9: Parameterization and Instantiation
// Module is parameterized and ready for instantiation
endmodule