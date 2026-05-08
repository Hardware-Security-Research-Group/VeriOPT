`timescale 1ns/1ps

// Step 2: Cosine Coefficient ROM
module cosine_rom (
    input [2:0] index,
    output reg [15:0] cos_coeff
);
    always @(*) begin
        case (index)
            3'd0: cos_coeff = 16'd16384; // Example coefficients
            3'd1: cos_coeff = 16'd15137;
            3'd2: cos_coeff = 16'd11585;
            3'd3: cos_coeff = 16'd6270;
            3'd4: cos_coeff = 16'd0;
            3'd5: cos_coeff = -16'd6270;
            3'd6: cos_coeff = -16'd11585;
            3'd7: cos_coeff = -16'd15137;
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

    // Step 3: Pipeline Registers
    reg [DATA_W-1:0] sample_reg;
    reg [2:0] index_reg;
    reg valid_pipeline[5:0]; // Adjust length based on pipeline stages

    // Step 4: Multiply-Accumulate (MAC) Structure
    reg [OUT_W-1:0] mac_reg[7:0]; // Intermediate accumulation registers

    // Step 5: Mode Selection Logic
    reg mode_reg;

    // Step 2: Cosine Coefficient
    wire [COEFF_W-1:0] cos_coeff;
    cosine_rom cos_rom(.index(index), .cos_coeff(cos_coeff));

    // Step 1: Module Declaration and Pipeline Logic
    integer i;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Step 10: Reset Logic
            sample_reg <= 0;
            index_reg <= 0;
            valid_pipeline <= 0;
            coeff_out <= 0;
            valid_out <= 0;
            index_out <= 0;
            for (i = 0; i < 8; i = i + 1) begin
                mac_reg[i] <= 0;
            end
        end else begin
            // Pipeline registers shifting
            sample_reg <= sample_in;
            index_reg <= index;
            valid_pipeline[0] <= valid_in;
            for (i = 1; i < 6; i = i + 1) begin
                valid_pipeline[i] <= valid_pipeline[i-1];
            end
            valid_out <= valid_pipeline[5];
            index_out <= index_reg;

            // Step 4: MAC calculation
            for (i = 0; i < 8; i = i + 1) begin
                if (i == index_reg) begin
                    mac_reg[i] <= mac_reg[i] + (sample_reg * cos_coeff);
                end
            end

            // Step 6: Scaling and Clamping
            if (mode) begin // IDCT
                coeff_out <= mac_reg[index_reg] >>> 3; // Example scaling
            end else begin // DCT
                coeff_out <= mac_reg[index_reg];
            end
        end
    end
endmodule