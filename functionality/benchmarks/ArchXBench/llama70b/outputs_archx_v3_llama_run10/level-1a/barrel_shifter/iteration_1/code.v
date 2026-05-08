// Define the barrel_shifter module
module barrel_shifter(
    input [N-1:0] data,
    input [M-1:0] shamt,
    input dir,
    input arith, // Optional: used when performing right arithmetic shifts
    output [N-1:0] out
);

// Step 1: Define Parameters and Signals
parameter N = 16; // data bit-width
parameter M = $clog2(N); // shift amount control width

// Step 2: Determine Shift Direction and Type
reg [N-1:0] left_shifted_data; // left shifted data
reg [N-1:0] right_shifted_data; // right shifted data

// Step 3: Perform Left Shift
// Use a generate statement to create a series of multiplexers
genvar i;
generate
    for (i = 0; i < N; i++) begin
        // Check if the current bit position is within the shift amount
        // Step 4: If within the shift amount, assign the shifted bit
        if (i < N - shamt && shamt < N) begin // Fix: Check if shift amount is within data width
            // Step 5: Assign the shifted bit
            assign left_shifted_data[i] = data[i + shamt];
        end else begin
            // Step 6: Fill vacant positions with zeros
            assign left_shifted_data[i] = 1'b0;
        end
    end
endgenerate

// Step 7: Perform Right Shift
genvar j;
generate
    for (j = 0; j < N; j++) begin
        // Check if the current bit position is within the shift amount
        if (j >= shamt && shamt < N) begin // Fix: Check if shift amount is within data width
            // Step 8: Assign the shifted bit
            assign right_shifted_data[j] = data[j - shamt];
        end else if (shamt >= N) begin // Fix: Handle shift amount greater than data width
            // Step 9: Assign the original data if shift amount is greater than data width
            assign right_shifted_data[j] = data[j];
        end else begin
            // Step 10: Fill vacant positions based on shift type
            // For arithmetic right shift, fill with the sign bit
            // For logical right shift, fill with zeros
            assign right_shifted_data[j] = (arith && data[N-1]) ? 1'b1 : 1'b0;
        end
    end
endgenerate

// Step 11: Assign Output Signal
// Use a conditional statement to assign the output signal based on the shift direction
always @(data, shamt, dir, arith) begin
    // Step 12: Check the shift direction
    if (dir) begin
        // Step 13: Assign the right shifted data
        if (shamt >= N) begin // Fix: Handle shift amount greater than data width
            out = data; // Fix: Assign the original data if shift amount is greater than data width
        end else begin
            out = right_shifted_data;
        end
    end else begin
        // Step 14: Assign the left shifted data
        if (shamt >= N) begin // Fix: Handle shift amount greater than data width
            out = data; // Fix: Assign the original data if shift amount is greater than data width
        end else begin
            out = left_shifted_data;
        end
    end
end

endmodule