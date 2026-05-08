`timescale 1ns/1ns

// Cosine Coefficients ROM Module
module cosine_rom #(parameter COEFF_W = 16) (
    input [2:0] index,
    output reg signed [COEFF_W-1:0] cos_coeff
);
    // Precomputed cosine coefficients for 8-point DCT
    always @(*) begin
        case (index)
            3'd0: cos_coeff = 16'd23170; // cos(pi/16)
            3'd1: cos_coeff = 16'd32138; // cos(3pi/16)
            3'd2: cos_coeff = 16'd30274; // cos(5pi/16)
            3'd3: cos_coeff = 16'd27246; // cos(7pi/16)
            3'd4: cos_coeff = 16'd23170; // cos(9pi/16)
            3'd5: cos_coeff = 16'd18205; // cos(11pi/16)
            3'd6: cos_coeff = 16'd12540; // cos(13pi/16)
            3'd7: cos_coeff = 16'd6393;  // cos(15pi/16)
            default: cos_coeff = 16'd0;
        endcase
    end
endmodule

// Main DCT/IDCT Module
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

    // Registers and wires for pipeline stages
    reg signed [DATA_W-1:0] sample_reg;
    reg signed [COEFF_W-1:0] cos_coeff;
    reg signed [OUT_W-1:0] accum;
    reg valid_pipe;
    reg [2:0] index_pipe;

    // Instantiate the cosine coefficient ROM
    cosine_rom #(COEFF_W) cos_rom (
        .index(index),
        .cos_coeff(cos_coeff)
    );

    // Input Registering Step
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            sample_reg <= 0;
            valid_pipe <= 0;
            index_pipe <= 0;
        end else if (valid_in) begin
            sample_reg <= sample_in;
            valid_pipe <= valid_in;
            index_pipe <= index;
        end
    end

    // Pipeline Stage for Multiply-Accumulate
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            accum <= 0;
        end else if (valid_pipe) begin
            // Multiply and accumulate step
            accum <= accum + (sample_reg * cos_coeff);
        end
    end

    // Output Registering Step
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            coeff_out <= 0;
            valid_out <= 0;
            index_out <= 0;
        end else if (valid_pipe) begin
            // Apply scaling if in IDCT mode
            if (mode)
                coeff_out <= accum >>> 3; // IDCT scaling
            else
                coeff_out <= accum;

            valid_out <= valid_pipe;
            index_out <= index_pipe;
        end
    end

endmodule