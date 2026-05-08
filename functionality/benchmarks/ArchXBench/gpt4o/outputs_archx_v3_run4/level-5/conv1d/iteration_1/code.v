`timescale 1ns/1ps

// Module: conv1d
// Description: Performs 1-D convolution on a serial input stream using a shift-register pipeline.
module conv1d #(
    parameter DATA_W = 8,             // Bit width of input sample
    parameter KERNEL_SIZE = 5,        // Kernel size (odd length 3-7)
    parameter GAIN_W = 4              // Bit growth to avoid overflow
) (
    input clk,                        // Clock signal
    input rst,                        // Synchronous reset (active-high)
    input valid_in,                   // Input-sample valid
    input [DATA_W-1:0] data_in,       // Serial input sample stream
    output reg valid_out,             // Output-sample valid
    output reg [DATA_W+GAIN_W-1:0] data_out // Convolved sample (extended width)
);

    // Step 2: Shift Register Implementation
    // Shift register to hold the sliding window of input samples
    reg [DATA_W-1:0] shift_reg [0:KERNEL_SIZE-1];
    integer i;
    
    // Step 3 & 4: Multiply-Accumulate Logic
    // Accumulator to hold the sum of products
    reg [DATA_W+GAIN_W+$clog2(KERNEL_SIZE)-1:0] accumulator;
    
    // Coefficients for convolution
    reg signed [DATA_W-1:0] COEFFS [0:KERNEL_SIZE-1];

    // Fix: Initialize COEFFS in an initial block (for simulation purposes)
    initial begin
        COEFFS[0] = 1;
        COEFFS[1] = 2;
        COEFFS[2] = 3;
        COEFFS[3] = 2;
        COEFFS[4] = 1;
    end
    
    // Step 7: Control Logic
    // Pipeline counter to manage valid output
    reg [$clog2(KERNEL_SIZE)-1:0] pipeline_counter;

    // Reset logic and shift register operation
    always @(posedge clk) begin
        if (rst) begin
            // Reset all registers
            valid_out <= 0;
            data_out <= 0;
            accumulator <= 0;
            pipeline_counter <= 0;
            // Fix: Reset each element of shift_reg individually
            for (i = 0; i < KERNEL_SIZE; i = i + 1) begin
                shift_reg[i] <= 0;
            end
        end else begin
            if (valid_in) begin
                // Shift operation
                for (i = KERNEL_SIZE-1; i > 0; i = i - 1) begin
                    shift_reg[i] <= shift_reg[i-1];
                end
                shift_reg[0] <= data_in;
                
                // Multiply-Accumulate operation
                accumulator <= 0;
                for (i = 0; i < KERNEL_SIZE; i = i + 1) begin
                    accumulator <= accumulator + shift_reg[i] * COEFFS[i];
                end

                // Increment pipeline counter
                if (pipeline_counter < KERNEL_SIZE-1) begin
                    pipeline_counter <= pipeline_counter + 1;
                    valid_out <= 0; // Output not valid until pipeline is full
                end else begin
                    valid_out <= 1; // Output valid
                    data_out <= accumulator[DATA_W+GAIN_W-1:0]; // Truncate/round the result
                end
            end
        end
    end

endmodule