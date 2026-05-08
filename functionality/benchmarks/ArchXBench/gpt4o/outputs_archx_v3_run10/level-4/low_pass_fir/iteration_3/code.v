`timescale 1ns/1ps

// Top-level module for low-pass FIR filter
module lowpass_fir #(
    parameter DATA_W = 16,          // Bit width of input sample
    parameter TAP_CNT = 31,         // Odd number of FIR taps (15–127)
    parameter GAIN_W = 4            // Bit growth to avoid overflow
) (
    input                       clk,        // Clock signal
    input                       rst,        // Synchronous reset (active-high)
    input                       valid_in,   // Input-sample valid
    input  [DATA_W-1:0]         data_in,    // Serial input sample stream
    output                      valid_out,  // Output-sample valid
    output reg [DATA_W+GAIN_W-1:0] data_out // Filtered sample (extended width)
);

    // Internal registers and wires
    reg [DATA_W-1:0] shift_reg[TAP_CNT-1:0]; // Shift register for storing input samples
    reg [DATA_W+GAIN_W-1:0] mac_result;      // Accumulator for MAC operations
    reg [DATA_W+GAIN_W-1:0] tap_values[TAP_CNT/2-1:0]; // Symmetric tap values
    reg [DATA_W-1:0] coeffs[TAP_CNT-1:0];    // Coefficient register
    reg [TAP_CNT-1:0] valid_delay;           // Valid signal delay line

    // Step 2: Shift Register Implementation
    always @(posedge clk) begin
        if (rst) begin
            // Fix: Reset all shift register values
            integer i; // Declare loop variable within the block
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                shift_reg[i] <= 0;
            end
        end else if (valid_in) begin
            // Shift in new data
            shift_reg[0] <= data_in;
            integer j; // Declare loop variable within the block
            for (j = 1; j < TAP_CNT; j = j + 1) begin
                shift_reg[j] <= shift_reg[j-1];
            end
        end
    end

    // Step 3: Symmetric Tap Calculation
    always @(*) begin
        integer k; // Declare loop variable within the block
        for (k = 0; k < TAP_CNT/2; k = k + 1) begin
            tap_values[k] = shift_reg[k] + shift_reg[TAP_CNT-1-k];
        end
    end

    // Step 4: Multiply-Accumulate (MAC) Implementation
    always @(posedge clk) begin
        if (rst) begin
            // Fix: Initialize mac_result on reset
            mac_result <= 0;
        end else if (valid_in) begin
            mac_result <= 0;
            integer m; // Declare loop variable within the block
            for (m = 0; m < TAP_CNT/2; m = m + 1) begin
                mac_result <= mac_result + tap_values[m] * coeffs[m];
            end
        end
    end

    // Step 5: Output Calculation with Saturation Logic
    always @(posedge clk) begin
        if (rst) begin
            data_out <= 0;
        end else begin
            // Fix: Ensure saturation logic is correctly implemented
            if (mac_result > {1'b0, {(DATA_W+GAIN_W-1){1'b1}}}) begin
                data_out <= {1'b0, {(DATA_W+GAIN_W-1){1'b1}}}; // Clip to max positive
            end else if (mac_result < {1'b1, {(DATA_W+GAIN_W-1){1'b0}}}) begin
                data_out <= {1'b1, {(DATA_W+GAIN_W-1){1'b0}}}; // Clip to max negative
            end else begin
                data_out <= mac_result; // Normal assignment
            end
        end
    end

    // Step 6: Valid Signal Propagation
    always @(posedge clk) begin
        if (rst) begin
            // Fix: Properly initialize valid_delay on reset
            valid_delay <= 0;
        end else begin
            valid_delay <= {valid_delay[TAP_CNT-2:0], valid_in}; // Shift valid signal
        end
    end
    assign valid_out = valid_delay[TAP_CNT-1]; // Assign last bit to valid_out

    // Step 7: Coefficient Handling
    initial begin
        integer n; // Declare loop variable within the block
        for (n = 0; n < TAP_CNT; n = n + 1) begin
            coeffs[n] = 16'h0; // Placeholder, replace with actual coefficient values
        end
    end

    // Optional Features: Not implemented here

endmodule