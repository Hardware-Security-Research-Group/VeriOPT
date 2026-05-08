`timescale 1ns/1ns

// High-pass FIR filter module definition
module highpass_fir #(
    parameter DATA_W = 16,       // Bit width of input sample
    parameter TAP_CNT = 31,      // Number of FIR taps (must be odd)
    parameter GAIN_W = 4         // Bit width for gain to avoid overflow
) (
    input                       clk,        // Clock signal
    input                       rst,        // Synchronous reset (active-high)
    input                       valid_in,   // Input-sample valid
    input      [DATA_W-1:0]     data_in,    // Serial input sample stream
    output reg                  valid_out,  // Output-sample valid
    output reg [DATA_W+GAIN_W-1:0] data_out // Filtered sample (extended width)
);

    // Internal registers and wires
    reg [DATA_W-1:0] shift_reg [0:TAP_CNT-1]; // Shift register for input samples
    reg [DATA_W+GAIN_W-1:0] accumulator;      // Accumulator for MAC operation
    reg [DATA_W-1:0] coeffs [0:TAP_CNT-1];    // FIR coefficients
    reg valid_shift_reg [0:TAP_CNT-1];        // Valid status shift register

    integer i;

    // Step 3: Clock and Reset Logic
    always @(posedge clk) begin
        if (rst) begin
            // Initialize shift registers, accumulator, and valid signal on reset
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                shift_reg[i] <= 0;
                valid_shift_reg[i] <= 0;
            end
            accumulator <= 0;
            valid_out <= 0;
        end else begin
            // Step 4: Input Sample Handling
            if (valid_in) begin
                // Shift the input samples in the register
                for (i = TAP_CNT-1; i > 0; i = i - 1) begin
                    shift_reg[i] <= shift_reg[i-1];
                    valid_shift_reg[i] <= valid_shift_reg[i-1];
                end
                shift_reg[0] <= data_in;
                valid_shift_reg[0] <= valid_in;
            end

            // Step 5: Multiply-Accumulate (MAC) Operation
            accumulator = 0; // Reset the accumulator each cycle
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                accumulator = accumulator + shift_reg[i] * coeffs[i];
            end

            // Step 6: Output Logic
            if (valid_shift_reg[TAP_CNT-1]) begin
                data_out <= accumulator;
                valid_out <= 1;
            end else begin
                valid_out <= 0;
            end
        end
    end

    // Step 2: Initialize Shift Register and Coefficients
    initial begin
        // Initialize FIR coefficients with actual values
        coeffs[0] = 16'h0001; // Example coefficient, replace with actual
        coeffs[1] = 16'h0002; // Example coefficient, replace with actual
        // Additional coefficients need to be filled up to coeffs[TAP_CNT-1]
        coeffs[TAP_CNT-1] = 16'h0001; // Example coefficient, replace with actual
    end

    // Step 7: Optional Features
    // Implement optional DC-blocking mode and dynamic reconfiguration if required.
    // Example of optional feature implementation (DC-blocking mode):
    // if (mode_dc_blocking) begin
    //     // Implement DC-blocking logic
    // end

endmodule