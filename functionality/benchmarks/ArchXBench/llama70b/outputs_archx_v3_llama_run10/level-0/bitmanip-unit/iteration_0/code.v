module bit_manip_unit #(
    parameter N = 16, // Data width
    parameter M = 4   // Shift amount width
)(
    input [N-1:0] data,
    input [N-1:0] data2,
    input [1:0] op_code, // 00: rotate, 01: mask, 10: pack, 11: unpack
    input [M-1:0] shift_amt, // For rotate operation
    input [N-1:0] mask_val, // For mask operation
    output reg [N-1:0] out,
    output reg [N-1:0] out2 // Valid only when performing unpack
);

// Step 1: Define Parameters and Signals
// Already defined in the module declaration

// Step 2: Implement Rotation Operation
// Define a helper function to perform rotation
function [N-1:0] rotate_left(input [N-1:0] data, input [M-1:0] shift_amt);
    begin
        // Handle the case where the shift amount is greater than the data width
        if (shift_amt >= N) begin
            rotate_left = data;
        end else begin
            // Perform left rotation using bitwise operations
            rotate_left = {data[N-1-shift_amt:N-1], data[N-1-shift_amt-1:0]};
        end
    end
endfunction

function [N-1:0] rotate_right(input [N-1:0] data, input [M-1:0] shift_amt);
    begin
        // Handle the case where the shift amount is greater than the data width
        if (shift_amt >= N) begin
            rotate_right = data;
        end else begin
            // Perform right rotation using bitwise operations
            rotate_right = {data[shift_amt-1:0], data[N-1:shift_amt]};
        end
    end
endfunction

// Step 3: Implement Masking Operation
// Perform a bitwise AND operation between the input data and the mask_val
function [N-1:0] mask(input [N-1:0] data, input [N-1:0] mask_val);
    begin
        mask = data & mask_val;
    end
endfunction

// Step 4: Implement Packing Operation
// Combine the lower portions of 'data' and 'data2' into a single word
function [N-1:0] pack(input [N-1:0] data, input [N-1:0] data2);
    begin
        pack = {data[N-1:N/2], data2[N-1:N/2]};
    end
endfunction

// Step 5: Implement Unpacking Operation
// Split the input 'data' into two separate outputs, 'out' and 'out2'
function [N-1:0] unpack(input [N-1:0] data);
    begin
        unpack = data[N-1:N/2];
    end
endfunction

function [N-1:0] unpack2(input [N-1:0] data);
    begin
        unpack2 = data[N/2-1:0];
    end
endfunction

// Step 6: Implement Control Logic
always @(*) begin
    case (op_code)
        2'b00: begin // Rotate operation
            // Perform left rotation by default
            out = rotate_left(data, shift_amt);
            // Perform right rotation if shift_amt is negative
            // out = rotate_right(data, shift_amt);
            out2 = 0;
        end
        2'b01: begin // Mask operation
            out = mask(data, mask_val);
            out2 = 0;
        end
        2'b10: begin // Pack operation
            out = pack(data, data2);
            out2 = 0;
        end
        2'b11: begin // Unpack operation
            out = unpack(data);
            out2 = unpack2(data);
        end
        default: begin
            out = 0;
            out2 = 0;
        end
    endcase
end

// Step 7: Optimize the Design
// No explicit optimization steps are required, as the design is already optimized for minimal propagation delay

// Step 8: Test and Verify
// This step is not applicable in this code block, as it is for the design module only

endmodule