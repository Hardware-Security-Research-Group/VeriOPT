`timescale 1ns/1ns

// Helper module: Shift Register for sliding window
module shift_register #(parameter DATA_W = 8, parameter KERNEL_SIZE = 5) (
    input clk,
    input rst,
    input valid_in,
    input [DATA_W-1:0] data_in,
    output reg [DATA_W-1:0] shift_reg [0:KERNEL_SIZE-1]
);
    integer i;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Initialize shift register to zero on reset
            for (i = 0; i < KERNEL_SIZE; i = i + 1) begin
                shift_reg[i] <= 0;
            end
        end else if (valid_in) begin
            // Shift in new data when valid
            for (i = KERNEL_SIZE-1; i > 0; i = i - 1) begin
                shift_reg[i] <= shift_reg[i-1];
            end
            shift_reg[0] <= data_in;
        end
    end
endmodule

// Main module: 1D Convolution with optional coefficient loading
module conv1d #(
    parameter DATA_W = 8,
    parameter KERNEL_SIZE = 5,
    parameter GAIN_W = 4
) (
    input clk,
    input rst,
    input valid_in,
    input [DATA_W-1:0] data_in,
    input load_coeff,                           // Signal to load new coefficients
    input [KERNEL_SIZE*DATA_W-1:0] new_coeffs,  // New coefficients input
    output reg valid_out,
    output reg [DATA_W+GAIN_W-1:0] data_out
);

    // Declare shift register instance
    reg [DATA_W-1:0] shift_reg [0:KERNEL_SIZE-1];
    shift_register #(DATA_W, KERNEL_SIZE) shift_reg_inst (
        .clk(clk),
        .rst(rst),
        .valid_in(valid_in),
        .data_in(data_in),
        .shift_reg(shift_reg)
    );

    // Coefficients for convolution (initial default values)
    reg signed [DATA_W-1:0] coeffs [0:KERNEL_SIZE-1];

    // Load new coefficients if load_coeff is high
    integer k;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Initial default coefficients
            coeffs[0] <= 1;
            coeffs[1] <= -1;
            coeffs[2] <= 2;
            coeffs[3] <= -2;
            coeffs[4] <= 1;
        end else if (load_coeff) begin
            // Load new coefficients when requested
            for (k = 0; k < KERNEL_SIZE; k = k + 1) begin
                coeffs[k] <= new_coeffs[k*DATA_W +: DATA_W];
            end
        end
    end

    // Accumulator for multiply-accumulate operation
    reg signed [DATA_W+GAIN_W+$clog2(KERNEL_SIZE)-1:0] accum;

    // Pipeline register for valid signal
    reg [KERNEL_SIZE-2:0] valid_pipeline;

    integer j;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset logic for accumulator and valid pipeline
            accum <= 0;
            valid_pipeline <= 0;
            valid_out <= 0;
            data_out <= 0;
        end else begin
            // Multiply and accumulate
            accum <= 0;
            for (j = 0; j < KERNEL_SIZE; j = j + 1) begin
                accum <= accum + shift_reg[j] * coeffs[j];
            end

            // Shift valid pipeline and set valid_out
            valid_pipeline <= {valid_pipeline[KERNEL_SIZE-3:0], valid_in};
            valid_out <= valid_pipeline[KERNEL_SIZE-2];

            // Output the accumulated result when valid
            if (valid_pipeline[KERNEL_SIZE-2]) begin
                data_out <= accum[DATA_W+GAIN_W-1:0]; // Truncate/round as needed
            end
        end
    end

    // Optional: Enable signal for power gating
    // Implement power gating here if necessary to reduce power during idle periods

endmodule