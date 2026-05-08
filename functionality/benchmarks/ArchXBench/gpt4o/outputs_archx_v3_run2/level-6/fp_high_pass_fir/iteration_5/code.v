`timescale 1ns/1ns

// Top-level module for the floating-point high-pass FIR filter
module fp_highpass_fir #(
    parameter TAP_CNT    = 31,    // Number of filter taps, must be an odd number
    parameter PIPE_DEPTH = 2      // Pipeline depth for each multiplier/adder
) (
    input                   clk,          // System clock
    input                   rst,          // Active-high synchronous reset
    input                   valid_in,     // Input handshake signal
    input       [31:0]      data_in,      // 32-bit IEEE-754 float input in hex
    input       [31:0]      coeffs_in,    // Input for coefficient loading
    input                   coeff_load,   // Signal to load coefficients
    output reg              valid_out,    // Output handshake signal
    output reg  [31:0]      data_out      // 32-bit IEEE-754 float output in hex
);

    // Internal Registers and Wires
    reg [31:0] delay_line [0:TAP_CNT-1];  // Tapped delay line for storing recent samples
    reg [31:0] coeffs_mem [0:TAP_CNT-1];  // Memory to hold FIR coefficients
    reg [31:0] product [0:TAP_CNT-1];     // Products of samples and coefficients
    reg [31:0] sum;                       // Accumulator for the adder tree
    integer i;                            // Loop index
    reg [7:0] sample_count;               // Counter for the number of input samples
    reg [4:0] coeff_index;                // Index to track coefficients being loaded

    // Fix: Load coefficients into coeffs_mem when coeff_load is high
    always @(posedge clk) begin
        if (rst) begin
            coeff_index <= 0;             // Reset coefficient index on reset
        end else if (coeff_load) begin
            coeffs_mem[coeff_index] <= coeffs_in; // Load coefficients using coeff_index
            coeff_index <= coeff_index + 1;       // Increment coefficient index
        end
    end

    // Step 3: Input Handling
    always @(posedge clk) begin
        if (rst) begin
            // Reset delay line and sample counter
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                delay_line[i] <= 32'b0;    // Zero-extend for initial TAP_CNT−1 cycles
            end
            sample_count <= 0;            // Reset sample counter
            valid_out <= 0;               // Reset valid_out
        end else if (valid_in && !coeff_load) begin
            // Shift the new input into the delay line
            for (i = TAP_CNT-1; i > 0; i = i - 1) begin
                delay_line[i] <= delay_line[i-1];
            end
            delay_line[0] <= data_in;
            sample_count <= sample_count + 1;
        end
    end

    // Step 4: Coefficient Multiplication
    always @(posedge clk) begin
        if (!rst && valid_in && !coeff_load) begin
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                // Pipelined multiplication (represented conceptually here)
                product[i] <= delay_line[i] * coeffs_mem[i]; // Replace with actual IEEE-754 multiplier
            end
        end
    end

    // Step 5: Adder Tree for Accumulation
    always @(posedge clk) begin
        if (!rst && valid_in && !coeff_load) begin
            sum = 32'b0;
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                // Pipelined accumulation (conceptual)
                sum = sum + product[i]; // Replace with actual IEEE-754 adder
            end
        end
    end

    // Step 6: Output Generation
    always @(posedge clk) begin
        if (!rst && valid_in && !coeff_load) begin
            if (sample_count >= TAP_CNT) begin
                data_out <= sum;          // Output the high-pass filtered result
                valid_out <= 1;           // Assert valid_out
            end else begin
                valid_out <= 0;           // Deassert valid_out until enough samples are processed
            end
        end
    end

    // Note: This code assumes a conceptual placeholder for IEEE-754 arithmetic operations.
    // Actual implementations would require specific floating-point libraries or IP cores for FPGA/ASIC.

endmodule