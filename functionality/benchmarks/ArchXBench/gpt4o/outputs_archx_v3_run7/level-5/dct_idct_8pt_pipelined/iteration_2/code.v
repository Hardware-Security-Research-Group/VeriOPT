`timescale 1ns/1ps

// Cosine ROM module to store precomputed cosine coefficients
module cosine_rom #(parameter COEFF_W = 16) (
    input [2:0] row_index,
    input [2:0] col_index,
    output reg [COEFF_W-1:0] cos_value
);
    // 8x8 Cosine coefficients for DCT/IDCT
    reg [COEFF_W-1:0] cos_rom [0:7][0:7];

    initial begin
        // Initialize the ROM with precomputed cosine values
        cos_rom[0][0] = 16'd23170; // Example value
        cos_rom[0][1] = 16'd32138;
        cos_rom[0][2] = 16'd30274;
        cos_rom[0][3] = 16'd27246;
        cos_rom[0][4] = 16'd23170;
        cos_rom[0][5] = 16'd18205;
        cos_rom[0][6] = 16'd12540;
        cos_rom[0][7] = 16'd6393;
        // Initialize other rows similarly...
        // Fill in the complete table with actual cosine values for a full implementation
    end

    always @* begin
        // Fix: Access the two-dimensional array using both row and column indices
        cos_value = cos_rom[row_index][col_index];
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

    // Step 3: Input Sampling Buffer
    reg [DATA_W-1:0] sample_buffer[0:7];
    integer i;

    // Step 2: Cosine Coefficient ROM instance
    wire [COEFF_W-1:0] cos_value;
    reg [2:0] col_index; // New register for column index
    cosine_rom #(COEFF_W) cos_rom_inst(
        .row_index(index), 
        .col_index(col_index), 
        .cos_value(cos_value)
    );

    // Step 4: Pipeline Stages
    reg [OUT_W-1:0] pipeline_stage[0:7];
    reg [2:0] index_reg[0:7];
    reg mode_reg[0:7];
    reg valid_reg[0:7]; // New register to track valid signal

    // Step 5: Multiply-Accumulate Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Step 9: Reset Logic
            for (i = 0; i < 8; i = i + 1) begin
                sample_buffer[i] <= 0;
                pipeline_stage[i] <= 0;
                index_reg[i] <= 0;
                mode_reg[i] <= 0;
                valid_reg[i] <= 0;
            end
            coeff_out <= 0;
            valid_out <= 0;
            index_out <= 0;
        end else if (valid_in) begin
            // Shift the samples into the buffer
            for (i = 7; i > 0; i = i - 1) begin
                sample_buffer[i] <= sample_buffer[i-1];
            end
            sample_buffer[0] <= sample_in;

            // Update column index for cosine ROM access
            for (i = 0; i < 8; i = i + 1) begin
                col_index <= i; // Cycle through column indices
                pipeline_stage[i] <= pipeline_stage[i] + (sample_buffer[i] * cos_value); // multiply-accumulate
                index_reg[i] <= index;
                mode_reg[i] <= mode;
                valid_reg[i] <= valid_in; // Track valid signal through pipeline
            end

            // Step 7: Output Computation
            if (mode == 0) begin
                // DCT mode logic
                coeff_out <= pipeline_stage[7];
            end else begin
                // IDCT mode logic with scaling
                coeff_out <= pipeline_stage[7] >> 3; // Example scaling
            end

            // Clip the output to prevent overflow
            if (coeff_out > (1 << (OUT_W - 1)) - 1) begin
                coeff_out <= (1 << (OUT_W - 1)) - 1;
            end else if (coeff_out < -(1 << (OUT_W - 1))) begin
                coeff_out <= -(1 << (OUT_W - 1));
            end

            // Step 8: Output Valid and Index Signals
            valid_out <= valid_reg[7]; // Use valid_reg for output validity
            index_out <= index_reg[7];
        end else begin
            valid_out <= 0;
        end
    end
endmodule