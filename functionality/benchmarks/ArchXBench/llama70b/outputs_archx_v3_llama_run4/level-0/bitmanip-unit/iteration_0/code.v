// Define a module for the bit manipulation unit
module bit_manip_unit(
    input [N-1:0] data,
    input [N-1:0] data2,
    input [1:0] op_code,     // 00: rotate, 01: mask, 10: pack, 11: unpack
    input [M-1:0] shift_amt, // For rotate operation
    input [N-1:0] mask_val,  // For mask operation
    output reg [N-1:0] out,
    output reg [N-1:0] out2 // Valid only when performing unpack
);

// Define parameters for data width (N) and rotation control width (M)
parameter N = 8;
parameter M = 3;

// Step 1: Define parameters and inputs
// (Already done above)

// Step 2: Implement rotation operation
// Implement a mechanism to support both left and right rotations
reg [N-1:0] rotated_data;
always @(posedge op_code or posedge shift_amt) begin
    // Check if the operation is rotation
    if (op_code == 2'b00) begin
        // Perform rotation
        if (shift_amt < N) begin
            // Rotate left
            rotated_data <= {data[N-1-shift_amt:0], data[N-1:N-shift_amt]};
        end else begin
            // Do not rotate if shift amount is greater than or equal to data width
            rotated_data <= data;
        end
    end
end

// Step 3: Implement mask operation
// Perform a bitwise AND operation between the input data and the mask_val
reg [N-1:0] masked_data;
always @(posedge op_code or posedge mask_val) begin
    // Check if the operation is mask
    if (op_code == 2'b01) begin
        // Perform mask operation
        masked_data <= data & mask_val;
    end
end

// Step 4: Implement pack operation
// Combine the lower portions of 'data' and 'data2' into a single word
reg [N-1:0] packed_data;
always @(posedge op_code or posedge data or posedge data2) begin
    // Check if the operation is pack
    if (op_code == 2'b10) begin
        // Perform pack operation
        packed_data <= {data[N-1:N/2], data2[N-1:N/2]};
    end
end

// Step 5: Implement unpack operation
// Split the input 'data' into two separate outputs, 'out' and 'out2'
reg [N-1:0] unpacked_data1;
reg [N-1:0] unpacked_data2;
always @(posedge op_code or posedge data) begin
    // Check if the operation is unpack
    if (op_code == 2'b11) begin
        // Perform unpack operation
        unpacked_data1 <= data[N-1:N/2];
        unpacked_data2 <= data[N/2-1:0];
    end
end

// Step 6: Implement control logic
// Use the op_code input to select the desired operation (rotate, mask, pack, or unpack)
always @(posedge op_code) begin
    case (op_code)
        2'b00: begin // rotate
            out <= rotated_data;
        end
        2'b01: begin // mask
            out <= masked_data;
        end
        2'b10: begin // pack
            out <= packed_data;
        end
        2'b11: begin // unpack
            out <= unpacked_data1;
            out2 <= unpacked_data2;
        end
    endcase
end

// Step 7: Implement output logic
// (Already done above)

// Step 8: Optimize design
// (No explicit optimization done in this code)

endmodule