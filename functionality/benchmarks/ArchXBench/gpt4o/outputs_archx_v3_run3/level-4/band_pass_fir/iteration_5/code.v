`timescale 1ns/1ns

module bandpass_fir #(
    parameter DATA_W  = 16,
    parameter TAP_CNT = 31,
    parameter GAIN_W  = 4,
    parameter [DATA_W-1:0] COEFFS [0:TAP_CNT-1] // Coefficients for FIR filter
) (
    input                       clk,         // Clock signal
    input                       rst,         // Synchronous reset (active-high)
    input                       valid_in,    // Input-sample valid
    input      [DATA_W-1:0]     data_in,     // Serial input sample stream
    output reg                  valid_out,   // Output-sample valid
    output reg [DATA_W+GAIN_W-1:0] data_out  // Filtered sample (extended width)
);

    // Step 2: Shift Register Implementation
    // Shift register to store the last TAP_CNT samples
    reg [DATA_W-1:0] shift_reg [0:TAP_CNT-1];
    integer i;

    // Step 3: Coefficient ROM or Storage
    // Coefficients are provided as a parameter

    // Step 4: FIR Filter MAC Operations
    reg [DATA_W+GAIN_W-1:0] accumulator; // Accumulator for MAC operations
    integer tap_index; // Index to iterate over taps

    // Step 5: Valid Signal Propagation
    reg [TAP_CNT-1:0] valid_pipeline; // Pipeline register for valid signal

    always @(posedge clk or posedge rst) begin // Fix: Use posedge for reset
        if (rst) begin
            // Step 6: Reset Logic
            // Initialize shift register, accumulator, and valid pipeline
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                shift_reg[i] <= 0;
            end
            accumulator <= 0;
            valid_pipeline <= 0;
            valid_out <= 0;
            data_out <= 0; // Ensure data_out is reset
        end else begin
            if (valid_in) begin
                // Shift the data through the register
                for (i = TAP_CNT-1; i > 0; i = i - 1) begin
                    shift_reg[i] <= shift_reg[i-1];
                end
                shift_reg[0] <= data_in;

                // Fix: Clear accumulator before starting MAC operation
                accumulator = 0;
                
                // Perform MAC operation
                for (tap_index = 0; tap_index < TAP_CNT; tap_index = tap_index + 1) begin
                    // Fix: Ensure correct multiplication with coefficients
                    accumulator = accumulator + shift_reg[tap_index] * COEFFS[tap_index];
                end

                // Step 7: Output Assignment
                // Assign the computed value to data_out
                data_out <= accumulator;
            end

            // Update valid pipeline and output
            valid_pipeline <= {valid_pipeline[TAP_CNT-2:0], valid_in};
            valid_out <= valid_pipeline[TAP_CNT-1];
        end
    end

    // Step 8: Edge Handling
    // Zero-padding is implicitly handled by initializing shift_reg to 0 on reset

endmodule