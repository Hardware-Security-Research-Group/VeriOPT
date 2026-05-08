`timescale 1ns/1ns

// Main module for high-pass FIR filter
module highpass_fir #(
    parameter DATA_W = 16,        // Bit width of the input sample
    parameter TAP_CNT = 31,       // Number of FIR taps (must be odd)
    parameter GAIN_W = 4          // Bit growth to avoid overflow
) (
    input clk,                    // Clock signal
    input rst,                    // Synchronous reset (active-high)
    input valid_in,               // Input-sample valid
    input [DATA_W-1:0] data_in,   // Serial input sample stream
    output reg valid_out,         // Output-sample valid
    output reg [DATA_W+GAIN_W-1:0] data_out // Filtered sample (extended width)
);

    // Step 2: Coefficient Initialization
    // Initialize the high-pass FIR filter coefficients
    reg [DATA_W-1:0] coeffs [0:TAP_CNT-1]; // Coefficient array
    initial begin
        // Example high-pass coefficients (Ensure Σh[n] = 0 for high-pass characteristics)
        coeffs[0] = 16'hFFFC; // Example coefficient value
        coeffs[1] = 16'h0003;
        coeffs[2] = 16'hFFFC;
        // Initialize other coefficients as needed for the specific application
    end

    // Step 3: Shift Register for Input Samples
    // Implement a shift register for incoming data samples
    reg [DATA_W-1:0] shift_reg [0:TAP_CNT-1];

    // Step 4: MAC Operation
    // Compute the dot product of samples and coefficients
    reg [DATA_W+GAIN_W-1:0] mac_result;
    integer i;

    // Step 6: Output Valid Signal Pipeline
    reg valid_pipeline [0:TAP_CNT-1];

    // Always block for main operations
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Step 10: Reset Logic
            // Reset logic to initialize registers and valid pipeline
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                shift_reg[i] <= 0;
                valid_pipeline[i] <= 0;
            end
            mac_result <= 0;
            valid_out <= 0;
            data_out <= 0;
        end else begin
            // Step 3: Shift Register Update
            if (valid_in) begin
                shift_reg[0] <= data_in;
                for (i = 1; i < TAP_CNT; i = i + 1) begin
                    shift_reg[i] <= shift_reg[i-1];
                end
            end

            // Step 4: MAC Operation
            mac_result <= 0;
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                mac_result <= mac_result + (shift_reg[i] * coeffs[i]);
            end

            // Step 6: Output Valid Signal
            valid_pipeline[0] <= valid_in;
            for (i = 1; i < TAP_CNT; i = i + 1) begin
                valid_pipeline[i] <= valid_pipeline[i-1];
            end
            valid_out <= valid_pipeline[TAP_CNT-1];

            // Step 4: Assign MAC result to data_out
            data_out <= mac_result;
        end
    end

    // Step 7: DC-blocking Mode (Optional)
    // Implemented as a mode switch for demonstration purposes
    // reg mode; // Uncomment if mode control is required
    // assign data_out = mode ? (data_out - DC_OFFSET) : data_out;

    // Step 11: Saturation and Rounding (Optional)
    // Example: Implement saturation logic if needed
    // wire [DATA_W+GAIN_W-1:0] saturated_data_out;
    // assign saturated_data_out = (mac_result > MAX_VALUE) ? MAX_VALUE : mac_result;

endmodule