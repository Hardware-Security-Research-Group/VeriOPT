`timescale 1ns/1ps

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
    output reg [DATA_W+GROWTH-1:0] real_out,
    output reg [DATA_W+GROWTH-1:0] imag_out,
    output reg valid_out,
    output reg last_out,
    output reg done
);

    // Derived parameter
    localparam STAGES = $clog2(POINTS);
    
    // Registers to hold intermediate values through the stages
    reg [DATA_W+GROWTH-1:0] stage_data_real[0:STAGES-1];
    reg [DATA_W+GROWTH-1:0] stage_data_imag[0:STAGES-1];
    reg stage_valid[0:STAGES-1];
    reg stage_last[0:STAGES-1];
    
    // Twiddle factor registers
    wire [DATA_W-1:0] twiddle_real[0:STAGES-1];
    wire [DATA_W-1:0] twiddle_imag[0:STAGES-1];
    
    // Instantiate the Twiddle Factor Generator
    generate
        genvar i;
        for (i = 0; i < STAGES; i = i + 1) begin : TWIDDLE_GEN
            twiddle_factor_generator #(
                .DATA_W(DATA_W)
            ) twf_gen (
                .stage(i),
                .twiddle_real(twiddle_real[i]),
                .twiddle_imag(twiddle_imag[i])
            );
        end
    endgenerate
    
    // Implement FFT Butterfly Modules for each stage
    generate
        for (i = 0; i < STAGES; i = i + 1) begin : FFT_STAGE
            if (i == 0) begin
                // First stage directly takes the input
                fft_butterfly #(
                    .DATA_W(DATA_W),
                    .GROWTH(GROWTH)
                ) butterfly (
                    .clk(clk),
                    .rst(rst),
                    .real_in(real_in),
                    .imag_in(imag_in),
                    .twiddle_real(twiddle_real[i]),
                    .twiddle_imag(twiddle_imag[i]),
                    .real_out(stage_data_real[i]),
                    .imag_out(stage_data_imag[i])
                );
            end else begin
                // Subsequent stages take the output of the previous stage
                fft_butterfly #(
                    .DATA_W(DATA_W+GROWTH),
                    .GROWTH(GROWTH)
                ) butterfly (
                    .clk(clk),
                    .rst(rst),
                    .real_in(stage_data_real[i-1]),
                    .imag_in(stage_data_imag[i-1]),
                    .twiddle_real(twiddle_real[i]),
                    .twiddle_imag(twiddle_imag[i]),
                    .real_out(stage_data_real[i]),
                    .imag_out(stage_data_imag[i])
                );
            end
            
            // Propagate valid and last signals
            always @(posedge clk or posedge rst) begin
                if (rst) begin
                    stage_valid[i] <= 0;
                    stage_last[i] <= 0;
                end else begin
                    if (i == 0) begin
                        stage_valid[i] <= valid_in;
                        stage_last[i] <= last_in;
                    end else begin
                        stage_valid[i] <= stage_valid[i-1];
                        stage_last[i] <= stage_last[i-1];
                    end
                end
            end
        end
    endgenerate
    
    // Output Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            real_out <= 0;
            imag_out <= 0;
            valid_out <= 0;
            last_out <= 0;
            done <= 0;
        end else begin
            real_out <= stage_data_real[STAGES-1];
            imag_out <= stage_data_imag[STAGES-1];
            valid_out <= stage_valid[STAGES-1];
            last_out <= stage_last[STAGES-1];
            done <= stage_valid[STAGES-1] && stage_last[STAGES-1];
        end
    end
endmodule

// Twiddle Factor Generator module
module twiddle_factor_generator #(
    parameter DATA_W = 16
) (
    input [DATA_W-1:0] stage,
    output [DATA_W-1:0] twiddle_real,
    output [DATA_W-1:0] twiddle_imag
);
    // Implementation of twiddle factor generation can be added here
    assign twiddle_real = 16'hXXXX; // Placeholder value
    assign twiddle_imag = 16'hXXXX; // Placeholder value
endmodule

// FFT Butterfly Module
module fft_butterfly #(
    parameter DATA_W = 16,
    parameter GROWTH = 4
) (
    input clk,
    input rst,
    input [DATA_W-1:0] real_in,
    input [DATA_W-1:0] imag_in,
    input [DATA_W-1:0] twiddle_real,
    input [DATA_W-1:0] twiddle_imag,
    output [DATA_W+GROWTH-1:0] real_out,
    output [DATA_W+GROWTH-1:0] imag_out
);
    // Implement the butterfly operation with twiddle factor multiplication
    // Placeholder logic
    assign real_out = real_in; // Placeholder
    assign imag_out = imag_in; // Placeholder
endmodule