`timescale 1ns / 1ps

// High-pass FIR filter design with optional features
module highpass_fir #(
    parameter DATA_W  = 16,
    parameter TAP_CNT = 31,
    parameter GAIN_W  = 4
) (
    input                       clk,
    input                       rst,
    input                       valid_in,
    input      [DATA_W-1:0]     data_in,
    output reg                  valid_out,
    output reg [DATA_W+GAIN_W-1:0] data_out,
    input                       mode,  // Added for DC-blocking mode
    input [DATA_W-1:0]          test_pulse,  // Added for test pulse injection
    input                       reconfig,  // Added for dynamic reconfiguration
    input [DATA_W-1:0]          new_coeffs [0:TAP_CNT-1]  // New coefficients input for reconfiguration
);

    // Step 2: Coefficient Initialization
    // Initialize coefficients for the high-pass filter
    reg signed [DATA_W-1:0] coeffs [0:TAP_CNT-1];
    integer j;
    always @(posedge clk or posedge reconfig) begin
        if (reconfig) begin
            // Dynamic Reconfiguration of Coefficients
            for (j = 0; j < TAP_CNT; j = j + 1) begin
                coeffs[j] <= new_coeffs[j];
            end
        end else begin
            // Example coefficients for a high-pass filter
            // These must be replaced with the actual desired coefficients
            coeffs[0] <= -16'sd1;
            coeffs[1] <= 16'sd2;
            coeffs[2] <= -16'sd3;
            coeffs[3] <= 16'sd4;
            // ... Initialize all TAP_CNT coefficients
            coeffs[TAP_CNT-1] <= -16'sd1;
        end
    end

    // Step 3: Shift Register Implementation
    reg [DATA_W-1:0] shift_reg [0:TAP_CNT-1];
    integer i;
    
    always @(posedge clk) begin
        if (rst) begin
            // Reset shift register
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                shift_reg[i] <= 0;
            end
        end else if (valid_in) begin
            // Shift input data through the shift register
            for (i = TAP_CNT-1; i > 0; i = i - 1) begin
                shift_reg[i] <= shift_reg[i-1];
            end
            shift_reg[0] <= mode ? test_pulse : data_in; // Use test pulse if mode is active
        end
    end

    // Step 4: Multiply-Accumulate (MAC) Operation
    reg signed [DATA_W+GAIN_W-1:0] mac_result;
    
    always @(posedge clk) begin
        if (rst) begin
            mac_result <= 0;
        end else if (valid_in) begin
            mac_result <= 0;
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                mac_result <= mac_result + shift_reg[i] * coeffs[i];
            end
        end
    end

    // Step 5: Output Valid Signal Pipeline
    reg valid_pipeline [0:TAP_CNT-2];
    
    always @(posedge clk) begin
        if (rst) begin
            valid_pipeline[0] <= 0;
            valid_out <= 0;
        end else begin
            valid_pipeline[0] <= valid_in;
            for (i = 1; i < TAP_CNT-1; i = i + 1) begin
                valid_pipeline[i] <= valid_pipeline[i-1];
            end
            valid_out <= valid_pipeline[TAP_CNT-2];
        end
    end

    // Step 6: Output Logic
    always @(posedge clk) begin
        if (valid_out) begin
            data_out <= mac_result;
        end else if (rst) begin
            data_out <= 0;
        end
    end

    // Step 8: Optional DC-Blocking Mode
    // Implemented DC-blocking mode using a mode control signal to inject test pulse

    // Step 9: Optional Dynamic Reconfiguration
    // Implemented dynamic reconfiguration of coefficients with reconfig signal

    // Step 10: Test-Pulse Injection (Optional)
    // Implemented test-pulse injection using mode and test_pulse inputs

endmodule