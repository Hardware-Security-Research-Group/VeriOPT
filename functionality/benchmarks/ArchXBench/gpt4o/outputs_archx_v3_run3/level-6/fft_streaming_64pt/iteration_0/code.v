`timescale 1ns/1ns

// Top-level module for 64-point streaming FFT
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

    // Derived parameters
    parameter STAGES = 6; // log2(64) = 6

    // Registers for pipeline stages
    reg [DATA_W+GROWTH-1:0] stage_real [0:STAGES-1];
    reg [DATA_W+GROWTH-1:0] stage_imag [0:STAGES-1];

    // Twiddle factor registers
    reg [DATA_W+GROWTH-1:0] twiddle_real, twiddle_imag;

    // Valid and last propagation
    reg valid_pipeline [0:STAGES-1];
    reg last_pipeline [0:STAGES-1];

    // Assign input to stage 0
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_pipeline[0] <= 0;
            last_pipeline[0] <= 0;
        end else begin
            stage_real[0] <= real_in;
            stage_imag[0] <= imag_in;
            valid_pipeline[0] <= valid_in;
            last_pipeline[0] <= last_in;
        end
    end

    // FFT stages processing
    genvar i;
    generate
        for (i = 0; i < STAGES; i = i + 1) begin : FFT_STAGES
            always @(posedge clk or posedge rst) begin
                if (rst) begin
                    stage_real[i+1] <= 0;
                    stage_imag[i+1] <= 0;
                    valid_pipeline[i+1] <= 0;
                    last_pipeline[i+1] <= 0;
                end else begin
                    // Fetch twiddle factors (twiddle factor generation is not shown here)
                    // twiddle_real, twiddle_imag = get_twiddle_factors(i);

                    // Perform butterfly computation
                    // Simplified butterfly computation for demonstration
                    stage_real[i+1] <= stage_real[i] + stage_imag[i]; // Example operation
                    stage_imag[i+1] <= stage_real[i] - stage_imag[i]; // Example operation

                    // Propagate valid and last signals
                    valid_pipeline[i+1] <= valid_pipeline[i];
                    last_pipeline[i+1] <= last_pipeline[i];
                end
            end
        end
    endgenerate

    // Output assignment
    assign real_out = stage_real[STAGES];
    assign imag_out = stage_imag[STAGES];
    assign valid_out = valid_pipeline[STAGES];
    assign last_out = last_pipeline[STAGES];
    assign done = last_pipeline[STAGES] && valid_pipeline[STAGES];

endmodule