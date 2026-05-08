// High-Pass FIR Filter - Streaming DSP Pipeline
`timescale 1ns/1ns

// High-Pass FIR Filter Module
module highpass_fir #(
    parameter DATA_W  = 16,            // Bit width of input sample
    parameter TAP_CNT = 31,            // Odd number of FIR taps
    parameter GAIN_W  = 4              // Bit growth to avoid overflow
) (
    input                       clk,   // Clock signal
    input                       rst,   // Synchronous reset (active-high)
    input                       valid_in, // Input-sample valid
    input      [DATA_W-1:0]     data_in,  // Serial input sample stream
    output reg                  valid_out, // Output-sample valid
    output reg [DATA_W+GAIN_W-1:0] data_out // Filtered sample (extended width)
);

    // Coefficient Storage
    // Fix: Initialize the coefficients for the high-pass FIR filter using an initial block
    reg signed [DATA_W-1:0] coeffs [0:TAP_CNT-1];

    initial begin
        // Use actual high-pass filter coefficients here
        coeffs[0]  = 16'hFFFE;
        coeffs[1]  = 16'hFFFD;
        coeffs[2]  = 16'hFFFC;
        coeffs[3]  = 16'hFFFB;
        coeffs[4]  = 16'hFFFA;
        coeffs[5]  = 16'hFFF9;
        coeffs[6]  = 16'hFFF8;
        coeffs[7]  = 16'hFFF7;
        coeffs[8]  = 16'hFFF6;
        coeffs[9]  = 16'hFFF5;
        coeffs[10] = 16'hFFF4;
        coeffs[11] = 16'hFFF3;
        coeffs[12] = 16'hFFF2;
        coeffs[13] = 16'hFFF1;
        coeffs[14] = 16'hFFF0;
        coeffs[15] = 16'hFFEF;
        coeffs[16] = 16'hFFEE;
        coeffs[17] = 16'hFFED;
        coeffs[18] = 16'hFFEC;
        coeffs[19] = 16'hFFEB;
        coeffs[20] = 16'hFFEA;
        coeffs[21] = 16'hFFE9;
        coeffs[22] = 16'hFFE8;
        coeffs[23] = 16'hFFE7;
        coeffs[24] = 16'hFFE6;
        coeffs[25] = 16'hFFE5;
        coeffs[26] = 16'hFFE4;
        coeffs[27] = 16'hFFE3;
        coeffs[28] = 16'hFFE2;
        coeffs[29] = 16'hFFE1;
        coeffs[30] = 16'hFFE0;  // Ensure you have the correct number of coefficients
    end

    // Shift Register for Input Samples
    reg signed [DATA_W-1:0] shift_reg [0:TAP_CNT-1];
    
    // Multiply-Accumulate Result
    reg signed [DATA_W+GAIN_W-1:0] mac_result;
    
    // Valid Signal Pipeline
    reg valid_pipeline [0:TAP_CNT-1];

    // Shift Register Logic
    integer i;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Fix: Ensure reset clears all registers
            // Reset the shift register and valid pipeline
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                shift_reg[i] <= 0;
                valid_pipeline[i] <= 0;
            end
            mac_result <= 0;
            valid_out <= 0;
        end else if (valid_in) begin
            // Shift the input samples and update the valid pipeline
            shift_reg[0] <= data_in;
            valid_pipeline[0] <= 1'b1;
            for (i = 1; i < TAP_CNT; i = i + 1) begin
                shift_reg[i] <= shift_reg[i-1];
                valid_pipeline[i] <= valid_pipeline[i-1];
            end
        end
    end

    // Multiply-Accumulate (MAC) Logic
    always @(posedge clk) begin
        if (rst) begin
            mac_result <= 0;
        end else if (valid_pipeline[TAP_CNT-1]) begin
            // Perform MAC operation
            mac_result <= 0;
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                mac_result <= mac_result + shift_reg[i] * coeffs[i];
            end
            // Set the output valid signal
            valid_out <= 1'b1;
            // Assign the MAC result to data_out
            data_out <= mac_result;
        end else begin
            valid_out <= 0;
        end
    end

    // Optional DC-Blocking Mode
    // Implement a DC-blocking mode if needed
    // This section can be expanded with a mode pin logic to implement a first-order HPF

    // Optional Dynamic Reconfiguration
    // Implement dynamic reconfiguration between multiple HPF bands if needed
    // Additional logic would be added here for dynamic reconfiguration

    // Optional Test-Pulse Injection
    // Implement a test-pulse injection port for on-chip self-calibration if needed
    // Additional logic would be added here for test-pulse injection

endmodule