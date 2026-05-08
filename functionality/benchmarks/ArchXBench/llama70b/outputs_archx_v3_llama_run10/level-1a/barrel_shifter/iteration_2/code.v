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
// Fix: No need for left_shifted_data and right_shifted_data
// reg [N-1:0] left_shifted_data; 
// reg [N-1:0] right_shifted_data;

// Perform left and right shifts
// Fix: Combined the two always blocks into a single one
always @(*) begin
    // Step 3: Check if the shift amount is greater than the data width
    if (shamt >= N) begin
        // Step 4: Assign the original data if the shift amount is greater than the data width
        out = data;
    end else if (dir) begin
        // Step 5: Check the shift type
        if (arith) begin
            // Step 6: Perform an arithmetic right shift
            out = $signed(data) >>> shamt;
        end else begin
            // Step 7: Perform a logical right shift
            out = data >> shamt;
        end
    end else begin
        // Step 8: Check if the shift amount is zero
        if (shamt == 0) begin
            // Step 9: Assign the original data if the shift amount is zero
            out = data;
        end else begin
            // Step 10: Perform a left shift
            out = data << shamt;
        end
    end
end

endmodule