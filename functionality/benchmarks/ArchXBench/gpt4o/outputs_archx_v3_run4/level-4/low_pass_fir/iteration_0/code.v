`timescale 1ns/1ns

// Module: Low-Pass FIR Filter with Streaming DSP Pipeline
module lowpass_fir #(
    parameter DATA_W  = 16,         // Bit width of input sample
    parameter TAP_CNT = 31,         // Odd number of FIR taps
    parameter GAIN_W  = 4           // Bit growth to avoid overflow
) (
    input                       clk,        // Clock signal
    input                       rst,        // Synchronous reset (active high)
    input                       valid_in,   // Input-sample valid
    input      [DATA_W-1:0]     data_in,    // Serial input sample stream
    input                       coeff_load, // Coefficient load signal
    input      [DATA_W-1:0]     coeff_in,   // Coefficient input for run-time load
    output reg                  valid_out,  // Output-sample valid
    output reg [DATA_W+GAIN_W-1:0] data_out // Filtered sample (extended width)
);

    // Internal Registers and Wires
    reg [DATA_W-1:0] data_reg [0:TAP_CNT-1]; // Shift register array for input samples
    reg [DATA_W-1:0] coeff_reg [0:TAP_CNT-1]; // Coefficient register array
    wire [DATA_W+GAIN_W-1:0] mac_result;      // Wire for MAC operation result
    integer i;

    // Step 2: Coefficient Initialization
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset coefficients
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                coeff_reg[i] <= 0;
            end
        end else if (coeff_load) begin
            // Load coefficients during runtime
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                coeff_reg[i] <= coeff_in;
            end
        end
    end

    // Step 3: Shift Register Logic for Input Data
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset all registers
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                data_reg[i] <= 0;
            end
        end else if (valid_in) begin
            // Shift data_in into the shift register
            for (i = TAP_CNT-1; i > 0; i = i - 1) begin
                data_reg[i] <= data_reg[i-1];
            end
            data_reg[0] <= data_in;
        end
    end

    // Step 4: Multiply-Accumulate (MAC) Pipeline
    reg [DATA_W+GAIN_W-1:0] acc; // Accumulator for MAC operation
    always @* begin
        acc = 0;
        for (i = 0; i < TAP_CNT/2; i = i + 1) begin
            acc = acc + data_reg[i] * coeff_reg[i] + data_reg[TAP_CNT-1-i] * coeff_reg[i];
        end
    end

    // Step 5: Output Computation
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_out <= 0;
            data_out <= 0;
        end else begin
            valid_out <= valid_in; // Output valid when input is valid
            data_out <= acc;       // Assign accumulated result to data_out
        end
    end

endmodule