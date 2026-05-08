`timescale 1ns/1ps

// Helper Module: Shift Register for Sliding Window
module shift_register #(parameter DATA_W = 8, parameter SIZE = 5) (
    input                    clk,
    input                    rst,
    input                    valid_in,
    input      [DATA_W-1:0]  data_in,
    output reg [DATA_W-1:0]  data_out [SIZE-1:0]
);
    integer i;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < SIZE; i = i + 1) begin
                data_out[i] <= 0; // Fix: Clear shift register on reset
            end
        end else if (valid_in) begin
            for (i = SIZE-1; i > 0; i = i - 1) begin
                data_out[i] <= data_out[i-1]; // Fix: Shift data through the register
            end
            data_out[0] <= data_in; // Fix: Load new data into the shift register
        end
    end
endmodule

// Main Module: 1D Convolution Streaming Filter
module conv1d #(
    parameter DATA_W      = 8,
    parameter KERNEL_SIZE = 5,
    parameter GAIN_W      = 4,
    parameter signed [DATA_W+GAIN_W-1:0] COEFFS [KERNEL_SIZE-1:0] = '{1, -1, 2, -2, 1}
) (
    input                       clk,
    input                       rst,
    input                       valid_in,
    input      [DATA_W-1:0]     data_in,
    output reg                  valid_out,
    output reg [DATA_W+GAIN_W-1:0] data_out
);

    // Internal signals
    wire [DATA_W-1:0] shift_reg_data[KERNEL_SIZE-1:0];
    // Fix: Ensure $clog2 is used correctly within a constant expression
    localparam integer ACC_WIDTH = DATA_W + GAIN_W + $clog2(KERNEL_SIZE);
    reg signed [ACC_WIDTH-1:0] accumulator;

    // Step 1: Instantiate the shift register module
    shift_register #(.DATA_W(DATA_W), .SIZE(KERNEL_SIZE)) shift_reg_inst (
        .clk(clk),
        .rst(rst),
        .valid_in(valid_in),
        .data_in(data_in),
        .data_out(shift_reg_data)
    );

    // Step 3: Multiply-Accumulate Logic
    integer j;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            accumulator <= 0;
            valid_out <= 0; // Fix: Reset valid_out on reset
        end else if (valid_in) begin
            accumulator <= 0;
            for (j = 0; j < KERNEL_SIZE; j = j + 1) begin
                accumulator <= accumulator + ($signed(shift_reg_data[j]) * COEFFS[j]); // Fix: Accumulate results
            end
            valid_out <= 1; // Fix: Set valid_out after processing
        end else begin
            valid_out <= 0; // Fix: Reset valid_out when not valid in
        end
    end

    // Step 4: Assign the accumulated result to data_out
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            data_out <= 0; // Fix: Reset data_out on reset
        end else if (valid_out) begin
            data_out <= accumulator[DATA_W+GAIN_W-1:0]; // Fix: Truncate/round the result
        end
    end

endmodule