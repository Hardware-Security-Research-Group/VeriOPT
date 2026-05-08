`timescale 1ns/1ps

// Corrected shift register module with individual element reset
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
            // Reset each element of the shift register individually
            for (i = 0; i < KERNEL_SIZE; i = i + 1) begin
                shift_reg[i] <= {DATA_W{1'b0}};
            end
        end else if (valid_in) begin
            shift_reg[0] <= data_in;
            for (i = 1; i < KERNEL_SIZE; i = i + 1) begin
                shift_reg[i] <= shift_reg[i-1];
            end
        end
    end
endmodule

// Main convolution module
module conv1d #(
    parameter DATA_W      = 8,
    parameter KERNEL_SIZE = 5,
    parameter GAIN_W      = 4
) (
    input                       clk,
    input                       rst,
    input                       valid_in,
    input      [DATA_W-1:0]     data_in,
    output reg                  valid_out,
    output reg [DATA_W+GAIN_W-1:0] data_out
);

    // Declare the shift register
    reg [DATA_W-1:0] shift_reg [0:KERNEL_SIZE-1];

    // Instantiate the shift register module
    shift_register #(.DATA_W(DATA_W), .KERNEL_SIZE(KERNEL_SIZE)) shift_reg_inst (
        .clk(clk),
        .rst(rst),
        .valid_in(valid_in),
        .data_in(data_in),
        .shift_reg(shift_reg)
    );

    // Coefficients for convolution
    reg signed [DATA_W-1:0] coeffs [0:KERNEL_SIZE-1];

    // Initialize coefficients individually
    initial begin
        coeffs[0] = 1; // Initialize each coefficient individually
        coeffs[1] = 1;
        coeffs[2] = 1;
        coeffs[3] = 0;
        coeffs[4] = 0;
    end

    // Accumulator for the convolution result
    reg signed [DATA_W + GAIN_W + $clog2(KERNEL_SIZE)-1:0] accum;

    // Multiply-accumulate logic
    integer j;
    reg signed [DATA_W + GAIN_W-1:0] mult_results [0:KERNEL_SIZE-1];

    always @(*) begin
        accum = 0;
        for (j = 0; j < KERNEL_SIZE; j = j + 1) begin
            // Multiply each shift register value with the corresponding coefficient
            mult_results[j] = shift_reg[j] * coeffs[j];
            // Accumulate the results
            accum = accum + mult_results[j];
        end
    end

    // Output logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_out <= 0;
            data_out <= 0;
        end else begin
            // Pass the valid signal through the pipeline
            valid_out <= valid_in;
            // Assign the accumulated result to data_out
            data_out <= accum[DATA_W + GAIN_W-1:0];  // Truncate/round as necessary
        end
    end

endmodule