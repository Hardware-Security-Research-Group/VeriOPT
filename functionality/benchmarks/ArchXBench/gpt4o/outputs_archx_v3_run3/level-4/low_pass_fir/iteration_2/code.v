`timescale 1ns/1ns

// Helper module for a symmetric FIR tap multiply-accumulate operation
module fir_tap #(parameter DATA_W = 16, parameter COEFF_W = 16, parameter GAIN_W = 4) (
    input  signed [DATA_W-1:0]      data_in,
    input  signed [COEFF_W-1:0]     coeff,
    output signed [DATA_W+GAIN_W-1:0] mac_out
);
    assign mac_out = data_in * coeff;
endmodule

module lowpass_fir #(
    parameter DATA_W  = 16,
    parameter TAP_CNT = 31,
    parameter GAIN_W  = 4
) (
    input                       clk,
    input                       rst,
    input                       valid_in,
    input      [DATA_W-1:0]     data_in,
    output reg                  valid_out,
    output reg [DATA_W+GAIN_W-1:0] data_out
);

    // Step 1: Define registers and wires
    reg [DATA_W-1:0] shift_reg [0:TAP_CNT-1]; // Shift register for input samples
    reg [15:0] coeff_reg [0:TAP_CNT/2-1];     // Coefficient register for half the taps (due to symmetry)
    reg signed [DATA_W+GAIN_W-1:0] mac_result; // Accumulator for the MAC operation
    reg [TAP_CNT-1:0] valid_pipeline;          // Pipeline for valid signal

    // Wires for intermediate multiplication results
    wire signed [DATA_W+GAIN_W-1:0] mac_out1 [0:TAP_CNT/2-1];
    wire signed [DATA_W+GAIN_W-1:0] mac_out2 [0:TAP_CNT/2-1];

    // Instantiate fir_tap modules
    // Fix: Move instantiation outside the procedural blocks using generate block
    genvar j;
    generate
        for (j = 0; j < TAP_CNT/2; j = j + 1) begin : tap_generation
            fir_tap #(.DATA_W(DATA_W), .COEFF_W(16), .GAIN_W(GAIN_W)) 
                tap_inst1 (.data_in(shift_reg[j]), .coeff(coeff_reg[j]), .mac_out(mac_out1[j]));
            fir_tap #(.DATA_W(DATA_W), .COEFF_W(16), .GAIN_W(GAIN_W)) 
                tap_inst2 (.data_in(shift_reg[TAP_CNT-1-j]), .coeff(coeff_reg[j]), .mac_out(mac_out2[j]));
        end
    endgenerate

    // Initializing coefficients (Insert actual coefficients here)
    initial begin
        // Example: Initialize with arbitrary coefficients
        coeff_reg[0] = 16'h0001;
        coeff_reg[1] = 16'h0002;
        // Continue initialization for all TAP_CNT/2 coefficients
    end

    // Step 2: Shift register logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset all shift registers
            integer i;
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                shift_reg[i] <= 0;
            end
            valid_pipeline <= 0; // Reset valid pipeline
        end else if (valid_in) begin
            // Shift data_in into the shift register
            shift_reg[0] <= data_in;
            integer k;
            for (k = 1; k < TAP_CNT; k = k + 1) begin
                shift_reg[k] <= shift_reg[k-1];
            end
            valid_pipeline <= {valid_pipeline[TAP_CNT-2:0], valid_in}; // Shift valid signal
        end
    end

    // Step 4: Multiply-Accumulate logic
    always @(posedge clk) begin
        if (valid_pipeline[TAP_CNT-1]) begin
            mac_result = 0; // Initialize accumulator
            integer m;
            for (m = 0; m < TAP_CNT/2; m = m + 1) begin
                // Fix: Use accumulated results from pre-generated taps
                mac_result = mac_result + mac_out1[m] + mac_out2[m];
            end
        end else begin
            mac_result = 0; // Ensure mac_result is reset when not valid
        end
    end

    // Step 5: Output logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            data_out <= 0;
            valid_out <= 0;
        end else if (valid_pipeline[TAP_CNT-1]) begin
            data_out <= mac_result; // Assign accumulated result to output
            valid_out <= 1;         // Set valid_out high after processing
        end else begin
            valid_out <= 0;
        end
    end

endmodule