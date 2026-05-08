`timescale 1ns/1ns

// Butterfly Unit Module
module butterfly_unit #(
    parameter DATA_W = 12,
    parameter COEFF_W = 16,
    parameter GAIN_W = 4
) (
    input signed [DATA_W-1:0] real_in1,
    input signed [DATA_W-1:0] imag_in1,
    input signed [DATA_W-1:0] real_in2,
    input signed [DATA_W-1:0] imag_in2,
    input signed [COEFF_W-1:0] twiddle_real,
    input signed [COEFF_W-1:0] twiddle_imag,
    input mode, // 0: FFT, 1: IFFT
    output reg signed [DATA_W+GAIN_W-1:0] real_out1,
    output reg signed [DATA_W+GAIN_W-1:0] imag_out1,
    output reg signed [DATA_W+GAIN_W-1:0] real_out2,
    output reg signed [DATA_W+GAIN_W-1:0] imag_out2
);
    always @(*) begin
        // Butterfly computation
        // Sum = Input1 + Input2
        real_out1 = real_in1 + real_in2;
        imag_out1 = imag_in1 + imag_in2;

        // Difference = (Input1 - Input2) * Twiddle Factor
        real_out2 = (real_in1 - real_in2) * twiddle_real - (imag_in1 - imag_in2) * twiddle_imag;
        imag_out2 = (real_in1 - real_in2) * twiddle_imag + (imag_in1 - imag_in2) * twiddle_real;

        // Adjust for IFFT mode
        if (mode) begin
            real_out2 = -real_out2;
            imag_out2 = -imag_out2;
        end
    end
endmodule

// Main FFT/IFFT Module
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

    // FSM states
    localparam IDLE = 0, LOAD = 1, COMPUTE = 2, OUTPUT = 3, DONE = 4;
    reg [2:0] state;

    // Initialize ROM for Twiddle Factors
    reg signed [COEFF_W-1:0] twiddle_rom_real [0:N/2-1];
    reg signed [COEFF_W-1:0] twiddle_rom_imag [0:N/2-1];
    initial begin
        // Example initialization for twiddle factors
        twiddle_rom_real[0] = 16'h4000; twiddle_rom_imag[0] = 16'h0000; // 1 + 0i
        twiddle_rom_real[1] = 16'h2D41; twiddle_rom_imag[1] = 16'hD2BF; // cos(45) + sin(45)i
        // Add other twiddle values here
    end

    // Buffers for computation
    reg signed [DATA_W+GAIN_W-1:0] data_buffer_real [0:N-1];
    reg signed [DATA_W+GAIN_W-1:0] data_buffer_imag [0:N-1];

    // Iteration and control
    reg [3:0] stage;
    reg [3:0] butterfly_index;
    wire signed [DATA_W+GAIN_W-1:0] real1, imag1, real2, imag2;

    // Instantiate the butterfly unit
    butterfly_unit #(.DATA_W(DATA_W), .COEFF_W(COEFF_W), .GAIN_W(GAIN_W)) butterfly (
        .real_in1(data_buffer_real[butterfly_index]),
        .imag_in1(data_buffer_imag[butterfly_index]),
        .real_in2(data_buffer_real[butterfly_index + N/2]),
        .imag_in2(data_buffer_imag[butterfly_index + N/2]),
        .twiddle_real(twiddle_rom_real[butterfly_index % (N/2)]),
        .twiddle_imag(twiddle_rom_imag[butterfly_index % (N/2)]),
        .mode(mode),
        .real_out1(real1),
        .imag_out1(imag1),
        .real_out2(real2),
        .imag_out2(imag2)
    );

    // FSM for control logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
            done <= 0;
        end else begin
            case (state)
                IDLE: begin
                    if (start) state <= LOAD;
                end
                LOAD: begin
                    // Load the input data into the buffer
                    integer i;
                    for (i = 0; i < N; i = i + 1) begin
                        data_buffer_real[i] <= data_real_in[i];
                        data_buffer_imag[i] <= data_imag_in[i];
                    end
                    stage <= 0;
                    butterfly_index <= 0;
                    state <= COMPUTE;
                end
                COMPUTE: begin
                    // Compute butterfly operations for the current stage
                    data_buffer_real[butterfly_index] <= real1;
                    data_buffer_imag[butterfly_index] <= imag1;
                    data_buffer_real[butterfly_index + N/2] <= real2;
                    data_buffer_imag[butterfly_index + N/2] <= imag2;
                    
                    butterfly_index <= butterfly_index + 1;
                    
                    if (butterfly_index == N/2 - 1) begin
                        butterfly_index <= 0;
                        stage <= stage + 1;

                        if (stage == $clog2(N) - 1) begin
                            state <= OUTPUT;
                        end
                    end
                end
                OUTPUT: begin
                    // Output the results
                    integer i;
                    for (i = 0; i < N; i = i + 1) begin
                        data_real_out[i] <= data_buffer_real[i];
                        data_imag_out[i] <= data_buffer_imag[i];
                    end
                    state <= DONE;
                end
                DONE: begin
                    done <= 1;
                    state <= IDLE;
                end
            endcase
        end
    end

endmodule