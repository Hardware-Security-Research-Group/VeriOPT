`timescale 1ns/1ps

// Helper module for multiplier-accumulator
module mac_unit #(
    parameter DATA_W = 16,
    parameter GAIN_W = 4
)(
    input signed [DATA_W-1:0] data1,
    input signed [DATA_W-1:0] data2,
    input signed [DATA_W+GAIN_W-1:0] coeff,
    output signed [DATA_W+GAIN_W-1:0] mac_out
);
    assign mac_out = data1 * coeff + data2 * coeff;
endmodule

// Top-level FIR filter module
module lowpass_fir #(
    parameter DATA_W  = 16,
    parameter TAP_CNT = 31,
    parameter GAIN_W  = 4
)(
    input                       clk,
    input                       rst,
    input                       valid_in,
    input      [DATA_W-1:0]     data_in,
    output reg                  valid_out,
    output reg [DATA_W+GAIN_W-1:0] data_out
);

    // Step 2: Shift Register Tap Chain
    reg [DATA_W-1:0] shift_reg [0:TAP_CNT-1];
    integer i;

    // Step 3: Coefficient Storage
    reg [DATA_W+GAIN_W-1:0] coeff [0:TAP_CNT-1];
    initial begin
        // Example coefficient initialization; these should be adjusted for your specific filter design
        coeff[0] = 32'h0001;
        coeff[1] = 32'h0002;
        // Initialize other coefficients as needed
        // ...
        coeff[TAP_CNT-1] = 32'h0001;
    end

    // Step 4: Multiply-Accumulate (MAC) Unit and Step 5: Output Generation
    reg signed [DATA_W+GAIN_W-1:0] accumulator;
    wire signed [DATA_W+GAIN_W-1:0] mac_result;
    mac_unit #(.DATA_W(DATA_W), .GAIN_W(GAIN_W)) mac (
        .data1(shift_reg[0]), 
        .data2(shift_reg[TAP_CNT-1]), 
        .coeff(coeff[0]), 
        .mac_out(mac_result)
    );

    // Step 6: Valid Signal Management
    reg [7:0] sample_count; // To count the samples processed

    always @(posedge clk) begin
        if (rst) begin
            // Step 7: Reset Logic
            valid_out <= 0;
            data_out <= 0;
            sample_count <= 0;
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                shift_reg[i] <= 0;
            end
        end else if (valid_in) begin
            // Shift the input data into the shift register
            for (i = TAP_CNT-1; i > 0; i = i - 1) begin
                shift_reg[i] <= shift_reg[i-1];
            end
            shift_reg[0] <= data_in;

            // Perform the MAC operation
            accumulator <= mac_result;
            for (i = 1; i < TAP_CNT/2; i = i + 1) begin
                accumulator <= accumulator + shift_reg[i] * coeff[i] + shift_reg[TAP_CNT-i-1] * coeff[i];
            end

            // Output the result after the initial latency
            if (sample_count >= TAP_CNT-1) begin
                valid_out <= 1;
                data_out <= accumulator;
            end else begin
                valid_out <= 0;
                accumulator <= 0;
            end

            sample_count <= sample_count + 1;
        end
    end
endmodule