`timescale 1ns/1ps

// Helper Module: Twiddle Factor ROM
module twiddle_rom #(parameter STAGES = 6, parameter WIDTH = 16, parameter POINTS = 64)
(
    input [STAGES-1:0] stage,
    input [WIDTH-1:0] index,
    output reg [2*WIDTH-1:0] twiddle_factor_real,
    output reg [2*WIDTH-1:0] twiddle_factor_imag
);
    // Example: Populate with actual precomputed twiddle factors
    reg [2*WIDTH-1:0] twiddle_rom_real [0:POINTS-1];
    reg [2*WIDTH-1:0] twiddle_rom_imag [0:POINTS-1];
    
    initial begin
        // Populate with precomputed values for a 64-point FFT
        // These values should be filled in based on FFT size
    end
    
    always @(*) begin
        twiddle_factor_real = twiddle_rom_real[index];
        twiddle_factor_imag = twiddle_rom_imag[index];
    end
endmodule

// Helper Module: Radix-2 Butterfly Unit
module radix2_butterfly #(parameter DATA_W = 16, parameter GROWTH = 4)
(
    input [DATA_W-1:0] real_in1,
    input [DATA_W-1:0] imag_in1,
    input [DATA_W-1:0] real_in2,
    input [DATA_W-1:0] imag_in2,
    input [DATA_W+GROWTH-1:0] twiddle_real,
    input [DATA_W+GROWTH-1:0] twiddle_imag,
    output [DATA_W+GROWTH-1:0] real_out1,
    output [DATA_W+GROWTH-1:0] imag_out1,
    output [DATA_W+GROWTH-1:0] real_out2,
    output [DATA_W+GROWTH-1:0] imag_out2
);
    // Complex multiplication and addition/subtraction logic
    wire [DATA_W+GROWTH-1:0] twiddle_mult_real, twiddle_mult_imag;
    assign twiddle_mult_real = (real_in2 * twiddle_real - imag_in2 * twiddle_imag) >> GROWTH;
    assign twiddle_mult_imag = (real_in2 * twiddle_imag + imag_in2 * twiddle_real) >> GROWTH;
    assign real_out1 = real_in1 + twiddle_mult_real;
    assign imag_out1 = imag_in1 + twiddle_mult_imag;
    assign real_out2 = real_in1 - twiddle_mult_real;
    assign imag_out2 = imag_in1 - twiddle_mult_imag;
endmodule

// Main Module: FFT64 Streaming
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

    // Parameter for number of stages
    localparam STAGES = $clog2(POINTS);

    // Declare internal signals and registers
    reg [DATA_W-1:0] real_pipeline[0:STAGES-1][0:POINTS-1];
    reg [DATA_W-1:0] imag_pipeline[0:STAGES-1][0:POINTS-1];
    reg valid_pipeline[0:STAGES][0:POINTS-1];
    reg last_pipeline[0:STAGES][0:POINTS-1];
    reg done_pipeline[0:STAGES][0:POINTS-1];

    integer i, j;

    // Pipeline for FFT
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset pipeline state
            for (i = 0; i < STAGES; i = i + 1) begin
                for (j = 0; j < POINTS; j = j + 1) begin
                    real_pipeline[i][j] <= 0;
                    imag_pipeline[i][j] <= 0;
                    valid_pipeline[i][j] <= 0;
                    last_pipeline[i][j] <= 0;
                    done_pipeline[i][j] <= 0;
                end
            end
        end else if (valid_in) begin
            // Shift input into pipeline
            real_pipeline[0][0] <= real_in;
            imag_pipeline[0][0] <= imag_in;
            valid_pipeline[0][0] <= valid_in;
            last_pipeline[0][0] <= last_in;

            for (i = 0; i < STAGES; i = i + 1) begin
                for (j = 0; j < POINTS; j = j + 1) begin
                    real_pipeline[i+1][j] <= real_pipeline[i][j];
                    imag_pipeline[i+1][j] <= imag_pipeline[i][j];
                    valid_pipeline[i+1][j] <= valid_pipeline[i][j];
                    last_pipeline[i+1][j] <= last_pipeline[i][j];
                end
            end
        end
    end

    // Instantiate twiddle factor ROM for each stage
    wire [2*DATA_W-1:0] twiddle_real, twiddle_imag;
    twiddle_rom #(.STAGES(STAGES), .WIDTH(DATA_W), .POINTS(POINTS)) twiddle_rom_inst(
        .stage(i),
        .index(j),
        .twiddle_factor_real(twiddle_real),
        .twiddle_factor_imag(twiddle_imag)
    );

    // Instantiate butterfly units
    wire [DATA_W+GROWTH-1:0] real_out_butterfly, imag_out_butterfly;
    radix2_butterfly #(.DATA_W(DATA_W), .GROWTH(GROWTH)) butterfly_inst(
        .real_in1(real_pipeline[i][j]),
        .imag_in1(imag_pipeline[i][j]),
        .real_in2(real_pipeline[i][j+1]),
        .imag_in2(imag_pipeline[i][j+1]),
        .twiddle_real(twiddle_real),
        .twiddle_imag(twiddle_imag),
        .real_out1(real_out_butterfly),
        .imag_out1(imag_out_butterfly),
        .real_out2(real_out_butterfly),
        .imag_out2(imag_out_butterfly)
    );

    // Output assignment
    assign real_out = real_out_butterfly;
    assign imag_out = imag_out_butterfly;
    assign valid_out = valid_pipeline[STAGES][0];
    assign last_out = last_pipeline[STAGES][0];
    
    // Done signal logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            done_pipeline[STAGES][0] <= 0;
        end else begin
            // Logic to determine when FFT processing is complete
            done_pipeline[STAGES][0] <= last_pipeline[STAGES][0];
        end
    end

    assign done = done_pipeline[STAGES][0];

endmodule