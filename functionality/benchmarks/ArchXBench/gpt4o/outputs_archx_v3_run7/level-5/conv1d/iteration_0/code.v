`timescale 1ns / 1ps

// Helper Module: Shift Register for sliding window
module shift_register #(
    parameter DATA_W = 8,
    parameter KERNEL_SIZE = 5
)(
    input                        clk,
    input                        rst,
    input                        valid_in,
    input      [DATA_W-1:0]      data_in,
    output reg [DATA_W-1:0]      shift_reg [KERNEL_SIZE-1:0]
);
    integer i;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < KERNEL_SIZE; i = i + 1) begin
                shift_reg[i] <= 0;
            end
        end else if (valid_in) begin
            shift_reg[0] <= data_in;
            for (i = 1; i < KERNEL_SIZE; i = i + 1) begin
                shift_reg[i] <= shift_reg[i-1];
            end
        end
    end
endmodule

// Main Module: 1D Convolution Streaming
module conv1d #(
    parameter DATA_W      = 8,
    parameter KERNEL_SIZE = 5,
    parameter GAIN_W      = 4
)(
    input                       clk,
    input                       rst,
    input                       valid_in,
    input      [DATA_W-1:0]     data_in,
    output                      valid_out,
    output reg [DATA_W+GAIN_W-1:0] data_out
);

    // Declare registers and wires
    reg [DATA_W-1:0] shift_reg [KERNEL_SIZE-1:0];
    reg [DATA_W-1:0] coeffs [KERNEL_SIZE-1:0];
    reg [DATA_W+GAIN_W+1:0] accum;  // Adjust bit-width for accumulation
    reg [KERNEL_SIZE-1:0] valid_pipeline;
    
    // Initialize coefficients (example for fixed coefficients)
    initial begin
        coeffs[0] = 8'h01;  // Example coefficient values
        coeffs[1] = 8'h02;
        coeffs[2] = 8'h01;
        // Add more coefficients if KERNEL_SIZE > 3
    end

    // Instantiate Shift Register
    shift_register #(
        .DATA_W(DATA_W),
        .KERNEL_SIZE(KERNEL_SIZE)
    ) sr (
        .clk(clk),
        .rst(rst),
        .valid_in(valid_in),
        .data_in(data_in),
        .shift_reg(shift_reg)
    );

    // Multiply-Accumulate Logic
    integer j;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            accum <= 0;
        end else if (valid_in) begin
            accum <= 0;
            for (j = 0; j < KERNEL_SIZE; j = j + 1) begin
                accum <= accum + shift_reg[j] * coeffs[j];
            end
        end
    end

    // Output Generation and Valid Signal Handling
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            data_out <= 0;
            valid_pipeline <= 0;
        end else begin
            valid_pipeline <= {valid_pipeline[KERNEL_SIZE-2:0], valid_in};
            if (valid_pipeline[KERNEL_SIZE-1]) begin
                data_out <= accum[DATA_W+GAIN_W-1:0]; // Truncate/round result
            end
        end
    end

    assign valid_out = valid_pipeline[KERNEL_SIZE-1];

endmodule