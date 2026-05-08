`timescale 1ns/1ns

// Helper module for Shift Register Window Generator
module shift_register #(parameter DATA_W = 8, parameter KERNEL_SIZE = 5) (
    input clk,
    input rst,
    input [DATA_W-1:0] data_in,
    output reg [DATA_W-1:0] shift_reg [0:KERNEL_SIZE-1]
);
    integer i;
    always @(posedge clk) begin
        if (rst) begin
            // Initialize shift register to zero on reset
            for (i = 0; i < KERNEL_SIZE; i = i + 1) begin
                shift_reg[i] <= {DATA_W{1'b0}};
            end
        end else begin
            // Shift data through the register chain
            shift_reg[0] <= data_in;
            for (i = 1; i < KERNEL_SIZE; i = i + 1) begin
                shift_reg[i] <= shift_reg[i-1];
            end
        end
    end
endmodule

// Main module for 1D Convolution
module conv1d #(
    parameter DATA_W      = 8,
    parameter KERNEL_SIZE = 5,
    parameter GAIN_W      = 4,
    parameter [DATA_W-1:0] COEFFS [0:KERNEL_SIZE-1] = '{8'd1, 8'd2, 8'd1, 8'd2, 8'd1}
) (
    input                       clk,
    input                       rst,
    input                       valid_in,
    input      [DATA_W-1:0]     data_in,
    output reg                  valid_out,
    output reg [DATA_W+GAIN_W-1:0] data_out
);

    // Internal wires and registers
    reg [DATA_W-1:0] shift_reg [0:KERNEL_SIZE-1];
    reg [DATA_W+GAIN_W+$clog2(KERNEL_SIZE)-1:0] mac_accumulator;  // Accumulator for MAC
    reg [DATA_W-1:0] coeffs [0:KERNEL_SIZE-1]; // Register to hold coefficients

    // Instantiate the shift register module
    shift_register #(.DATA_W(DATA_W), .KERNEL_SIZE(KERNEL_SIZE)) shift_reg_inst (
        .clk(clk),
        .rst(rst),
        .data_in(data_in),
        .shift_reg(shift_reg)
    );

    // Coefficient loading logic (optional feature)
    initial begin
        // Load coefficients at the start if not configurable at runtime
        coeffs[0] = COEFFS[0];
        coeffs[1] = COEFFS[1];
        coeffs[2] = COEFFS[2];
        coeffs[3] = COEFFS[3];
        coeffs[4] = COEFFS[4];
    end

    integer j;
    always @(posedge clk) begin
        if (rst) begin
            // Reset logic
            mac_accumulator <= 0;
            valid_out <= 0;
            data_out <= 0;
        end else if (valid_in) begin
            // Multiply-accumulate logic
            mac_accumulator <= 0;  // Clear accumulator
            for (j = 0; j < KERNEL_SIZE; j = j + 1) begin
                mac_accumulator <= mac_accumulator + shift_reg[j] * coeffs[j];
            end

            // Output logic
            data_out <= mac_accumulator[DATA_W+GAIN_W-1:0];  // Truncate or round result
            valid_out <= 1;  // Set valid_out after processing
        end else begin
            valid_out <= 0;  // Clear valid_out if no valid input
        end
    end

endmodule