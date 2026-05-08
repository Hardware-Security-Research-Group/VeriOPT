`timescale 1ns/1ns

// Helper module for Radix-2 Butterfly computation
module radix2_butterfly #(
    parameter DATA_W = 16,
    parameter GROWTH = 4
) (
    input signed [DATA_W+GROWTH-1:0] real_a,
    input signed [DATA_W+GROWTH-1:0] imag_a,
    input signed [DATA_W+GROWTH-1:0] real_b,
    input signed [DATA_W+GROWTH-1:0] imag_b,
    input signed [DATA_W+GROWTH-1:0] twiddle_real,
    input signed [DATA_W+GROWTH-1:0] twiddle_imag,
    output signed [DATA_W+GROWTH-1:0] real_out_a,
    output signed [DATA_W+GROWTH-1:0] imag_out_a,
    output signed [DATA_W+GROWTH-1:0] real_out_b,
    output signed [DATA_W+GROWTH-1:0] imag_out_b
);
    wire signed [DATA_W+GROWTH-1:0] mult_real_b, mult_imag_b;

    // Perform complex multiplication for twiddle factor
    assign mult_real_b = (real_b * twiddle_real - imag_b * twiddle_imag) >> GROWTH;
    assign mult_imag_b = (real_b * twiddle_imag + imag_b * twiddle_real) >> GROWTH;

    // Calculate the output of Radix-2 Butterfly
    assign real_out_a = real_a + mult_real_b;
    assign imag_out_a = imag_a + mult_imag_b;
    assign real_out_b = real_a - mult_real_b;
    assign imag_out_b = imag_a - mult_imag_b;
endmodule

// Main FFT Module
module fft64_streaming #(
    parameter DATA_W = 16,
    parameter POINTS = 64,
    parameter GROWTH = 4
) (
    input clk,
    input rst,
    input [DATA_W-1:0] real_in,
    input [DATA_W-1:0] imag_in,
    input valid_in,
    input last_in,
    output [DATA_W+GROWTH-1:0] real_out,
    output [DATA_W+GROWTH-1:0] imag_out,
    output valid_out,
    output last_out,
    output done
);

    // Parameter for FFT stages
    localparam STAGES = $clog2(POINTS);

    // Internal signals
    reg [DATA_W+GROWTH-1:0] stage_real[0:STAGES-1][0:POINTS-1];
    reg [DATA_W+GROWTH-1:0] stage_imag[0:STAGES-1][0:POINTS-1];
    reg [STAGES:0] valid_pipeline;
    reg [STAGES:0] last_pipeline;
    reg done_reg;

    integer i;

    // Twiddle factor ROM (correctly sized for 64-point FFT)
    reg signed [DATA_W+GROWTH-1:0] twiddle_real_rom[0:POINTS/2-1];
    reg signed [DATA_W+GROWTH-1:0] twiddle_imag_rom[0:POINTS/2-1];

    initial begin
        // Initialize twiddle factors with placeholder values
        // Correct initialization with actual twiddle factors needed
        integer t;
        for (t = 0; t < POINTS/2; t = t + 1) begin
            twiddle_real_rom[t] = 16'h0001; // Placeholder
            twiddle_imag_rom[t] = 16'h0000; // Placeholder
        end
    end

    // Step 1: Load input into the first stage
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < POINTS; i = i + 1) begin
                stage_real[0][i] <= 0;
                stage_imag[0][i] <= 0;
            end
            valid_pipeline[0] <= 0;
            last_pipeline[0] <= 0;
        end else if (valid_in) begin
            stage_real[0][0] <= {{GROWTH{real_in[DATA_W-1]}}, real_in};
            stage_imag[0][0] <= {{GROWTH{imag_in[DATA_W-1]}}, imag_in};
            for (i = 1; i < POINTS; i = i + 1) begin
                stage_real[0][i] <= stage_real[0][i-1];
                stage_imag[0][i] <= stage_imag[0][i-1];
            end
            valid_pipeline[0] <= valid_in;
            last_pipeline[0] <= last_in;
        end
    end

    // Step 2: Implement FFT stages with Butterfly computations
    genvar stage, j;  // Declare both stage and j as genvars
    generate
        for (stage = 0; stage < STAGES; stage = stage + 1) begin : fft_stage
            for (j = 0; j < POINTS/2; j = j + 1) begin : butterfly_pair
                // Ensure twiddle factor indexing is within bounds
                wire signed [DATA_W+GROWTH-1:0] twiddle_real = twiddle_real_rom[j];
                wire signed [DATA_W+GROWTH-1:0] twiddle_imag = twiddle_imag_rom[j];

                // Use intermediate wires to handle output from the butterfly
                wire signed [DATA_W+GROWTH-1:0] real_out_a, imag_out_a, real_out_b, imag_out_b;

                radix2_butterfly #(.DATA_W(DATA_W), .GROWTH(GROWTH)) butterfly_inst (
                    .real_a(stage_real[stage][j]),
                    .imag_a(stage_imag[stage][j]),
                    .real_b(stage_real[stage][j+2**stage]),
                    .imag_b(stage_imag[stage][j+2**stage]),
                    .twiddle_real(twiddle_real),
                    .twiddle_imag(twiddle_imag),
                    .real_out_a(real_out_a),
                    .imag_out_a(imag_out_a),
                    .real_out_b(real_out_b),
                    .imag_out_b(imag_out_b)
                );

                // Assign outputs from butterfly to the next stage
                always @(posedge clk) begin
                    stage_real[stage+1][j] <= real_out_a;
                    stage_imag[stage+1][j] <= imag_out_a;
                    stage_real[stage+1][j+2**stage] <= real_out_b;
                    stage_imag[stage+1][j+2**stage] <= imag_out_b;
                end
            end

            always @(posedge clk or posedge rst) begin
                if (rst) begin
                    valid_pipeline[stage+1] <= 0;
                    last_pipeline[stage+1] <= 0;
                end else begin
                    valid_pipeline[stage+1] <= valid_pipeline[stage];
                    last_pipeline[stage+1] <= last_pipeline[stage];
                end
            end
        end
    endgenerate

    // Step 3: Output the final stage results
    assign real_out = stage_real[STAGES-1][0];
    assign imag_out = stage_imag[STAGES-1][0];
    assign valid_out = valid_pipeline[STAGES];
    assign last_out = last_pipeline[STAGES];

    // Step 4: Done signal generation
    always @(posedge clk or posedge rst) begin
        if (rst)
            done_reg <= 0;
        else if (last_pipeline[STAGES])
            done_reg <= 1;
        else
            done_reg <= 0;
    end
    assign done = done_reg;

endmodule