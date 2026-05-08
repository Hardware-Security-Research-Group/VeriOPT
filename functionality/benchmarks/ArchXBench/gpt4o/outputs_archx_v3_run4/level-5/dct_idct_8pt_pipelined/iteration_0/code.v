`timescale 1ns/1ps

// Module for the pipelined 8-point 1D Fixed-Point DCT and IDCT
module dct1d_8_pipeline #(
    parameter DATA_W = 12,
    parameter COEFF_W = 16,
    parameter OUT_W = 18
) (
    input clk,
    input rst,
    input [DATA_W-1:0] sample_in,
    input valid_in,
    input mode, // 0 = DCT, 1 = IDCT
    input [2:0] index,
    output reg [OUT_W-1:0] coeff_out,
    output reg valid_out,
    output reg [2:0] index_out
);

    // Step 2: Internal Registers and Wires
    reg [DATA_W-1:0] sample_reg [0:7];
    reg [COEFF_W-1:0] cosine_coeff [0:7][0:7];
    reg [OUT_W-1:0] mac_result [0:7];
    reg [2:0] index_reg;
    reg valid_reg;
    
    // Step 3: Precomputed Cosine Coefficients
    initial begin
        // Example coefficients, replace with actual cosine values
        cosine_coeff[0][0] = 16'h1D; // Similar assignments for all cosine coefficients
        // More cosine coefficients initialization here...
    end

    // Step 4: Pipeline Stages
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset logic
            index_reg <= 0;
            valid_reg <= 0;
        end
        else if (valid_in) begin
            // Stage 1: Sampling
            sample_reg[index] <= sample_in;
            index_reg <= index;
            valid_reg <= valid_in;
        end
    end

    // Step 6: Multiply-Accumulate (MAC) Structure
    integer i, j;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < 8; i = i + 1)
                mac_result[i] <= 0;
        end
        else if (valid_reg) begin
            for (i = 0; i < 8; i = i + 1) begin
                mac_result[i] <= 0;
                for (j = 0; j < 8; j = j + 1) begin
                    mac_result[i] <= mac_result[i] + sample_reg[j] * cosine_coeff[i][j];
                end
            end
        end
    end

    // Step 5 & 7: Mode Selection and Scaling
    wire [OUT_W-1:0] scaled_result;
    assign scaled_result = (mode == 1'b1) ? (mac_result[index_reg] >>> 3) : mac_result[index_reg];

    // Step 8: Index and Valid Signal Management
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            coeff_out <= 0;
            valid_out <= 0;
            index_out <= 0;
        end
        else begin
            coeff_out <= scaled_result;
            valid_out <= valid_reg;
            index_out <= index_reg;
        end
    end

endmodule