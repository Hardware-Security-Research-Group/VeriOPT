// Define the Bit Manipulation Unit module
module bit_manip_unit #(
    parameter N = 32,  // Width of the main data input and output
    parameter M = 5    // Width of the shift amount for the rotate operation
)(
    input [N-1:0] data,      // Primary input data
    input [N-1:0] data2,     // Secondary input data for pack operation
    input [1:0] op_code,     // Operation selection: 00=Rotate, 01=Mask, 10=Pack, 11=Unpack
    input [M-1:0] shift_amt, // Shift amount for rotate operation
    input [N-1:0] mask_val,  // Mask value for mask operation
    output reg [N-1:0] out,  // Output result
    output reg [N-1:0] out2  // Secondary output for unpack operation
);

    // Internal wires to hold operation results
    wire [N-1:0] rotated_data;
    wire [N-1:0] masked_data;
    wire [N-1:0] packed_data;
    wire [N-1:0] unpacked_data1, unpacked_data2;

    // Step 2: Rotate Operation
    // Perform rotation based on op_code and shift_amt
    assign rotated_data = (op_code == 2'b00) ? (data << shift_amt) | (data >> (N - shift_amt)) : data;

    // Step 3: Mask Operation
    // Perform bitwise AND between data and mask_val
    assign masked_data = (op_code == 2'b01) ? (data & mask_val) : data;

    // Step 4: Pack Operation
    // Combine data and data2 into a single word
    assign packed_data = (op_code == 2'b10) ? {data[N/2-1:0], data2[N/2-1:0]} : data;

    // Step 5: Unpack Operation
    // Split data into two separate outputs
    assign unpacked_data1 = (op_code == 2'b11) ? data[N-1:N/2] : data;
    assign unpacked_data2 = (op_code == 2'b11) ? data[N/2-1:0] : data2;

    // Step 6: Operation Selection
    always @(*) begin
        case (op_code)
            2'b00: out = rotated_data;     // Rotate operation
            2'b01: out = masked_data;      // Mask operation
            2'b10: out = packed_data;      // Pack operation
            2'b11: begin
                out = unpacked_data1;      // Unpack operation, primary output
                out2 = unpacked_data2;     // Unpack operation, secondary output
            end
            default: out = data;           // Default case
        endcase
    end

endmodule