`timescale 1ns/1ps

// Helper module for cosine coefficient ROM
module cosine_rom #(
    parameter COEFF_W = 16
) (
    input [2:0] index,
    output reg [COEFF_W-1:0] coeff_out
);
    // Precomputed cosine coefficients for 8-point DCT
    reg [COEFF_W-1:0] cosine_coeffs [0:7];
    
    initial begin
        // Example values, should be replaced with actual cosine coefficients
        cosine_coeffs[0] = 16'd23170;
        cosine_coeffs[1] = 16'd32138;
        cosine_coeffs[2] = 16'd30274;
        cosine_coeffs[3] = 16'd27246;
        cosine_coeffs[4] = 16'd23170;
        cosine_coeffs[5] = 16'd18205;
        cosine_coeffs[6] = 16'd12540;
        cosine_coeffs[7] = 16'd6393;
    end

    always @(*) begin
        coeff_out = cosine_coeffs[index];
    end
endmodule

// Main module for pipelined 8-point 1D DCT/IDCT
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

    // Declare registers for pipeline stages
    reg [DATA_W-1:0] sample_reg1;
    reg [COEFF_W-1:0] coeff_reg1;
    reg valid_reg1;
    reg [2:0] index_reg1;

    reg [OUT_W-1:0] mac_result;
    reg [OUT_W-1:0] scaled_result;
    reg valid_reg2;
    reg [2:0] index_reg2;

    // Instantiate cosine ROM
    wire [COEFF_W-1:0] cosine_coeff;
    cosine_rom #(.COEFF_W(COEFF_W)) cos_rom (
        .index(index),
        .coeff_out(cosine_coeff)
    );

    // Stage 1: Input Register Stage
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            sample_reg1 <= 0;
            valid_reg1 <= 0;
            index_reg1 <= 0;
        end else if (valid_in) begin
            sample_reg1 <= sample_in;
            valid_reg1 <= valid_in;
            index_reg1 <= index;
        end
    end

    // Stage 2: Multiply-Accumulate (MAC) Units
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            mac_result <= 0;
            valid_reg2 <= 0;
            index_reg2 <= 0;
        end else if (valid_reg1) begin
            coeff_reg1 <= cosine_coeff;
            mac_result <= sample_reg1 * cosine_coeff;
            valid_reg2 <= valid_reg1;
            index_reg2 <= index_reg1;
        end
    end

    // Stage 3: Accumulation and Scaling
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            scaled_result <= 0;
        end else if (valid_reg2) begin
            if (mode == 1'b0) begin
                // DCT mode
                scaled_result <= mac_result;
            end else begin
                // IDCT mode: divide by 8
                scaled_result <= mac_result >>> 3;
            end
        end
    end

    // Stage 4: Output Register Stage
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            coeff_out <= 0;
            valid_out <= 0;
            index_out <= 0;
        end else if (valid_reg2) begin
            coeff_out <= scaled_result;
            valid_out <= valid_reg2;
            index_out <= index_reg2;
        end
    end

endmodule