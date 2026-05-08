`timescale 1ns/1ps

module fft16_iterative #(
    parameter N = 16,
    parameter DATA_W = 12,
    parameter COEFF_W = 16,
    parameter GAIN_W = 4
) (
    input clk,
    input rst,
    input start,
    input mode, // 0: FFT, 1: IFFT
    input signed [DATA_W-1:0] data_real_in [0:N-1],
    input signed [DATA_W-1:0] data_imag_in [0:N-1],
    output reg signed [DATA_W+GAIN_W-1:0] data_real_out [0:N-1],
    output reg signed [DATA_W+GAIN_W-1:0] data_imag_out [0:N-1],
    output reg done
);

    // State Machine States
    localparam IDLE = 2'b00, INIT = 2'b01, COMPUTE = 2'b10, COMPLETE = 2'b11;
    reg [1:0] state;
    
    // Stage and Butterfly Index
    reg [3:0] stage;
    reg [3:0] butterfly_index;
    
    // Twiddle Factor ROM
    reg signed [COEFF_W-1:0] twiddle_real;
    reg signed [COEFF_W-1:0] twiddle_imag;
    
    // Data Buffers
    reg signed [DATA_W+GAIN_W-1:0] real_data_buffer [0:N-1];
    reg signed [DATA_W+GAIN_W-1:0] imag_data_buffer [0:N-1];
    
    // Done Register
    reg done_reg;
    
    // Twiddle Factor ROM
    twiddle_rom #(.N(N), .COEFF_W(COEFF_W)) twiddle_rom_inst (
        .stage(stage),
        .index(butterfly_index),
        .mode(mode),
        .twiddle_real(twiddle_real),
        .twiddle_imag(twiddle_imag)
    );
    
    // State Machine for Control Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
            stage <= 0;
            butterfly_index <= 0;
            done_reg <= 0;
        end else begin
            case (state)
                IDLE: begin
                    if (start) begin
                        state <= INIT;
                    end
                end
                INIT: begin
                    // Initialize Buffers
                    integer i;
                    for (i = 0; i < N; i = i + 1) begin
                        real_data_buffer[i] <= {{GAIN_W{data_real_in[i][DATA_W-1]}}, data_real_in[i]};
                        imag_data_buffer[i] <= {{GAIN_W{data_imag_in[i][DATA_W-1]}}, data_imag_in[i]};
                    end
                    stage <= 0;
                    butterfly_index <= 0;
                    state <= COMPUTE;
                end
                COMPUTE: begin
                    // Perform Butterfly Operation
                    if (butterfly_index < N/2) begin
                        perform_butterfly(
                            real_data_buffer[butterfly_index],
                            imag_data_buffer[butterfly_index],
                            real_data_buffer[butterfly_index + N/2],
                            imag_data_buffer[butterfly_index + N/2],
                            twiddle_real,
                            twiddle_imag,
                            real_data_buffer[butterfly_index],
                            imag_data_buffer[butterfly_index],
                            real_data_buffer[butterfly_index + N/2],
                            imag_data_buffer[butterfly_index + N/2]
                        );
                        butterfly_index <= butterfly_index + 1;
                    end else begin
                        butterfly_index <= 0;
                        if (stage < $clog2(N) - 1) begin
                            stage <= stage + 1;
                        end else begin
                            state <= COMPLETE;
                        end
                    end
                end
                COMPLETE: begin
                    // Assign Outputs
                    integer j;
                    for (j = 0; j < N; j = j + 1) begin
                        data_real_out[j] <= real_data_buffer[j];
                        data_imag_out[j] <= imag_data_buffer[j];
                    end
                    done_reg <= 1;
                    state <= IDLE;
                end
            endcase
        end
    end
    
    // Assign Done Signal
    assign done = done_reg;
    
    // Butterfly Operation Task
    task perform_butterfly(
        input signed [DATA_W+GAIN_W-1:0] real_in1,
        input signed [DATA_W+GAIN_W-1:0] imag_in1,
        input signed [DATA_W+GAIN_W-1:0] real_in2,
        input signed [DATA_W+GAIN_W-1:0] imag_in2,
        input signed [COEFF_W-1:0] twiddle_real,
        input signed [COEFF_W-1:0] twiddle_imag,
        output signed [DATA_W+GAIN_W-1:0] real_out1,
        output signed [DATA_W+GAIN_W-1:0] imag_out1,
        output signed [DATA_W+GAIN_W-1:0] real_out2,
        output signed [DATA_W+GAIN_W-1:0] imag_out2
    );
        // Perform the butterfly calculations
        reg signed [DATA_W+GAIN_W-1:0] temp_real, temp_imag;
        
        // Calculate the twiddle multiplication
        temp_real = real_in2 * twiddle_real - imag_in2 * twiddle_imag;
        temp_imag = real_in2 * twiddle_imag + imag_in2 * twiddle_real;
        
        // Update the outputs
        real_out1 = real_in1 + temp_real;
        imag_out1 = imag_in1 + temp_imag;
        real_out2 = real_in1 - temp_real;
        imag_out2 = imag_in1 - temp_imag;
    endtask
    
endmodule

// Twiddle Factor ROM Module
module twiddle_rom #(
    parameter N = 16,
    parameter COEFF_W = 16
) (
    input [3:0] stage,
    input [3:0] index,
    input mode, // 0: FFT, 1: IFFT
    output reg signed [COEFF_W-1:0] twiddle_real,
    output reg signed [COEFF_W-1:0] twiddle_imag
);
    // ROM contents for twiddle factors
    // This section should contain the pre-calculated twiddle factors
    // For simplicity, we'll use a simple lookup
    reg signed [COEFF_W-1:0] twiddle_rom_real [0:N-1];
    reg signed [COEFF_W-1:0] twiddle_rom_imag [0:N-1];
    
    initial begin
        // Initialize twiddle ROM with example values
        // Actual values should be calculated based on FFT and IFFT requirements
        twiddle_rom_real[0] = {COEFF_W{1'b0}}; // Example value
        twiddle_rom_imag[0] = {COEFF_W{1'b0}}; // Example value
        // Populate the rest of the ROM
    end
    
    always @(*) begin
        // Select the appropriate twiddle factor based on the stage and index
        twiddle_real = twiddle_rom_real[index];
        twiddle_imag = mode ? -twiddle_rom_imag[index] : twiddle_rom_imag[index];
    end
endmodule