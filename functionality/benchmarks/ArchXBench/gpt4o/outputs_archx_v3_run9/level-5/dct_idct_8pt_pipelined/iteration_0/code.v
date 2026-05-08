`timescale 1ns/1ps

// Module for pipelined 8-point 1D DCT/IDCT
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

    // Step 3: Internal Registers and Wires
    reg [DATA_W-1:0] sample_reg [0:7]; // To hold input samples
    reg [OUT_W-1:0] mac_reg [0:7]; // Accumulated results
    reg [OUT_W-1:0] result_reg [0:7]; // Final DCT/IDCT results

    // Precomputed cosine coefficients
    reg [COEFF_W-1:0] cosine_coeff [0:7][0:7];

    // Initialize cosine coefficients
    initial begin
        // Populate cosine_coeff with precomputed values or shift-add approximations
        // Example values (to be replaced with actual precomputed values):
        cosine_coeff[0][0] = 16'h4000; // Example coefficient
        // ... Fill in other coefficients as needed
    end

    // Step 4: Pipeline Stages
    // Stage 1: Input Latching
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            integer i;
            for (i = 0; i < 8; i = i + 1) begin
                sample_reg[i] <= 0;
            end
        end else if (valid_in) begin
            sample_reg[index] <= sample_in;
        end
    end

    // Stage 2 and 3: Cosine Multiplication and Accumulation (MAC)
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            integer i;
            for (i = 0; i < 8; i = i + 1) begin
                mac_reg[i] <= 0;
            end
        end else if (valid_in) begin
            integer k, n;
            for (k = 0; k < 8; k = k + 1) begin
                mac_reg[k] <= 0;
                for (n = 0; n < 8; n = n + 1) begin
                    // Multiply and accumulate
                    if (mode == 0) begin // DCT mode
                        mac_reg[k] <= mac_reg[k] + (sample_reg[n] * cosine_coeff[n][k]);
                    end else begin // IDCT mode
                        mac_reg[k] <= mac_reg[k] + (sample_reg[n] * cosine_coeff[k][n]);
                    end
                end
            end
        end
    end

    // Stage 4: Result Handling
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            integer i;
            for (i = 0; i < 8; i = i + 1) begin
                result_reg[i] <= 0;
            end
        end else begin
            integer i;
            for (i = 0; i < 8; i = i + 1) begin
                // Scale results for IDCT if necessary
                if (mode == 1) begin
                    result_reg[i] <= mac_reg[i] >>> 3; // Divide by 8 for IDCT
                end else begin
                    result_reg[i] <= mac_reg[i];
                end
                // Clamp to avoid overflow
                if (result_reg[i] > (1 << (OUT_W - 1)) - 1) begin
                    result_reg[i] <= (1 << (OUT_W - 1)) - 1;
                end else if (result_reg[i] < -(1 << (OUT_W - 1))) begin
                    result_reg[i] <= -(1 << (OUT_W - 1));
                end
            end
        end
    end

    // Step 6: Output Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            coeff_out <= 0;
            valid_out <= 0;
            index_out <= 0;
        end else begin
            coeff_out <= result_reg[index];
            valid_out <= valid_in;
            index_out <= index;
        end
    end

endmodule