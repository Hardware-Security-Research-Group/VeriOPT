// Define the high-pass FIR filter module
module highpass_fir #(
    parameter DATA_W = 16,             // Bit width of input sample
    parameter TAP_CNT = 31,            // Number of FIR taps (must be odd)
    parameter GAIN_W = 4               // Bit growth to avoid overflow
) (
    input wire clk,                    // Clock signal
    input wire rst,                    // Synchronous reset (active-high)
    input wire valid_in,               // Input-sample valid
    input wire [DATA_W-1:0] data_in,   // Serial input sample stream
    output reg valid_out,              // Output-sample valid
    output reg [DATA_W+GAIN_W-1:0] data_out // Filtered sample (extended width)
);

    // Declare coefficients for the high-pass filter
    reg signed [DATA_W-1:0] coeffs [0:TAP_CNT-1];
    
    // Step 2: Initialize coefficients (for simplicity, using a parameterized constant array)
    initial begin
        // Example coefficients for a high-pass filter (replace with actual values)
        coeffs[0] = -16'sd1;
        coeffs[1] = -16'sd2;
        // ...
        coeffs[TAP_CNT-1] = -16'sd1;
    end

    // Step 3: Declare shift register for input samples
    reg signed [DATA_W-1:0] sample_reg [0:TAP_CNT-1];

    // Step 4: Implement Multiply-Accumulate (MAC) logic
    reg signed [DATA_W+GAIN_W-1:0] accumulator;

    integer i;  // Loop variable

    // Always block for shifting samples and performing MAC
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Step 7: Reset all registers and outputs
            valid_out <= 0;
            data_out <= 0;
            accumulator <= 0;
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                sample_reg[i] <= 0;
            end
        end else if (valid_in) begin
            // Shift the samples in the register
            for (i = TAP_CNT-1; i > 0; i = i - 1) begin
                sample_reg[i] <= sample_reg[i-1];
            end
            sample_reg[0] <= data_in;

            // Perform Multiply-Accumulate operation
            accumulator <= 0;
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                accumulator <= accumulator + sample_reg[i] * coeffs[i];
            end

            // Step 5: Assign the accumulated result to data_out
            data_out <= accumulator;
            valid_out <= 1;  // Set valid_out to indicate a valid output sample
        end else begin
            valid_out <= 0;  // Clear valid_out if no valid input
        end
    end

endmodule