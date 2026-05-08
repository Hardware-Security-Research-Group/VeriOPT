`timescale 1ns/1ps

// Helper module: Cosine Coefficient ROM
module cosine_rom (
    input [2:0] index,
    output reg [15:0] coeff
);
    always @(*) begin
        case (index)
            3'd0: coeff = 16'd23170; // cos(pi/16)
            3'd1: coeff = 16'd32138; // cos(3pi/16)
            3'd2: coeff = 16'd30274; // cos(5pi/16)
            3'd3: coeff = 16'd27246; // cos(7pi/16)
            3'd4: coeff = 16'd23170; // cos(9pi/16)
            3'd5: coeff = 16'd18205; // cos(11pi/16)
            3'd6: coeff = 16'd12540; // cos(13pi/16)
            3'd7: coeff = 16'd6392;  // cos(15pi/16)
            default: coeff = 16'd0;
        endcase
    end
endmodule

// Main module: Pipelined 8-point 1D DCT/IDCT
module dct1d_8_pipeline #(
    parameter DATA_W = 12,
    parameter COEFF_W = 16,
    parameter OUT_W = 18
) (
    input clk,
    input rst,
    input [DATA_W-1:0] sample_in,
    input valid_in,
    input mode,  // 0 = DCT, 1 = IDCT
    input [2:0] index,
    output reg [OUT_W-1:0] coeff_out,
    output reg valid_out,
    output reg [2:0] index_out
);

    // Registers for pipeline stages
    reg [DATA_W-1:0] sample_stage1;
    reg [OUT_W-1:0] mac_result;
    reg [2:0] index_reg;
    reg valid_stage1;

    // Instantiate Cosine Coefficient ROM
    wire [COEFF_W-1:0] cosine_coeff;
    cosine_rom coeff_rom (
        .index(index),
        .coeff(cosine_coeff)
    );

    // Step 1: Module Declaration and Input Handling
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            sample_stage1 <= 0;
            index_reg <= 0;
            valid_stage1 <= 0;
        end else if (valid_in) begin
            sample_stage1 <= sample_in;
            index_reg <= index;
            valid_stage1 <= 1;
        end
    end

    // Step 4: Multiply-Accumulate (MAC) Operation
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            mac_result <= 0;
        end else if (valid_stage1) begin
            // Perform MAC operation
            mac_result <= sample_stage1 * cosine_coeff; // Simplified for illustration
        end
    end

    // Step 6: Output Control
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            coeff_out <= 0;
            valid_out <= 0;
            index_out <= 0;
        end else if (valid_stage1) begin
            // Adjust based on mode
            if (mode) begin
                // IDCT mode adjustments (e.g., scaling)
                coeff_out <= mac_result >>> 3; // Divide by 8 for IDCT scaling
            end else begin
                coeff_out <= mac_result;
            end
            valid_out <= 1;
            index_out <= index_reg;
        end else begin
            valid_out <= 0;
        end
    end

endmodule