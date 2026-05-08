`timescale 1ns/1ps

// Butterfly Unit Module
module butterfly_unit #(
    parameter DATA_W = 12,
    parameter COEFF_W = 16
)(
    input signed [DATA_W-1:0] a_real, a_imag,
    input signed [DATA_W-1:0] b_real, b_imag,
    input signed [COEFF_W-1:0] twiddle_real, twiddle_imag,
    output reg signed [DATA_W:0] out1_real, out1_imag,
    output reg signed [DATA_W:0] out2_real, out2_imag
);
    // Butterfly computation
    always @* begin
        // Compute the sum and difference
        out1_real = a_real + b_real;
        out1_imag = a_imag + b_imag;

        out2_real = a_real - b_real;
        out2_imag = a_imag - b_imag;

        // Apply twiddle factor rotation
        // Fix: Multiplication and addition for complex numbers with proper bit-shift
        out2_real = ((out2_real * twiddle_real) - (out2_imag * twiddle_imag)) >>> COEFF_W;
        out2_imag = ((out2_real * twiddle_imag) + (out2_imag * twiddle_real)) >>> COEFF_W;
    end
endmodule

// Twiddle Factor ROM Module
module twiddle_rom #(
    parameter N = 16,
    parameter COEFF_W = 16
)(
    input [3:0] index,
    input mode, // 0: FFT, 1: IFFT
    output reg signed [COEFF_W-1:0] twiddle_real,
    output reg signed [COEFF_W-1:0] twiddle_imag
);
    // Precomputed twiddle factors for FFT and IFFT
    reg signed [COEFF_W-1:0] twiddle_rom_real [0:N/2-1];
    reg signed [COEFF_W-1:0] twiddle_rom_imag [0:N/2-1];

    // Fix: Initialize arrays using an initial block
    initial begin
        twiddle_rom_real[0] = 16'h7FFF;
        twiddle_rom_real[1] = 16'h7641;
        twiddle_rom_real[2] = 16'h5A82;
        twiddle_rom_real[3] = 16'h30FB;
        twiddle_rom_real[4] = 16'h0000;
        twiddle_rom_real[5] = 16'hCF05;
        twiddle_rom_real[6] = 16'hA57E;
        twiddle_rom_real[7] = 16'h89BE;

        twiddle_rom_imag[0] = 16'h0000;
        twiddle_rom_imag[1] = 16'hCF05;
        twiddle_rom_imag[2] = 16'hA57E;
        twiddle_rom_imag[3] = 16'h89BE;
        twiddle_rom_imag[4] = 16'h8000;
        twiddle_rom_imag[5] = 16'h89BE;
        twiddle_rom_imag[6] = 16'hA57E;
        twiddle_rom_imag[7] = 16'hCF05;
    end

    always @* begin
        if (mode == 0) begin
            // FFT mode
            twiddle_real = twiddle_rom_real[index];
            twiddle_imag = twiddle_rom_imag[index];
        end else begin
            // IFFT mode (conjugate the twiddle factors)
            twiddle_real = twiddle_rom_real[index];
            twiddle_imag = -twiddle_rom_imag[index];
        end
    end
endmodule

// Main FFT/IFFT Module
// Fix: Ensure the module name matches the testbench
module ifft16_iterative #(
    parameter N = 16,
    parameter DATA_W = 12,
    parameter COEFF_W = 16,
    parameter GAIN_W = 4
)(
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

    // FSM state definitions
    localparam IDLE = 0, LOAD = 1, COMPUTE = 2, OUTPUT = 3, DONE = 4;
    reg [2:0] state, next_state;

    // Registers for stage and butterfly count
    reg [3:0] stage_count;
    reg [3:0] butterfly_count;

    // Registers for data storage
    reg signed [DATA_W-1:0] data_real [0:N-1];
    reg signed [DATA_W-1:0] data_imag [0:N-1];

    // Temporary registers for butterfly computation
    reg signed [DATA_W:0] temp_real1, temp_imag1;
    reg signed [DATA_W:0] temp_real2, temp_imag2;

    // Twiddle factor storage
    wire signed [COEFF_W-1:0] twiddle_real, twiddle_imag;

    // Instantiate Twiddle ROM
    twiddle_rom #(.N(N), .COEFF_W(COEFF_W)) twiddle_rom_inst (
        .index(butterfly_count),
        .mode(mode),
        .twiddle_real(twiddle_real),
        .twiddle_imag(twiddle_imag)
    );

    // Instantiate Butterfly Unit
    butterfly_unit #(.DATA_W(DATA_W), .COEFF_W(COEFF_W)) butterfly_inst (
        .a_real(data_real[butterfly_count]),
        .a_imag(data_imag[butterfly_count]),
        .b_real(data_real[butterfly_count + N/2]),
        .b_imag(data_imag[butterfly_count + N/2]),
        .twiddle_real(twiddle_real),
        .twiddle_imag(twiddle_imag),
        .out1_real(temp_real1),
        .out1_imag(temp_imag1),
        .out2_real(temp_real2),
        .out2_imag(temp_imag2)
    );

    // FSM Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
            done <= 0;
            stage_count <= 0;
            butterfly_count <= 0;
        end else begin
            state <= next_state;
        end
    end

    // Next state logic
    always @* begin
        case (state)
            IDLE: begin
                if (start)
                    next_state = LOAD;
                else
                    next_state = IDLE;
            end

            LOAD: begin
                next_state = COMPUTE;
            end
            
            COMPUTE: begin
                if (stage_count == $clog2(N) && butterfly_count == N/2 - 1)
                    next_state = OUTPUT;
                else if (butterfly_count == N/2 - 1)
                    next_state = COMPUTE;
                else
                    next_state = COMPUTE;
            end

            OUTPUT: begin
                next_state = DONE;
            end

            DONE: begin
                next_state = IDLE;
            end

            default: next_state = IDLE;
        endcase
    end

    // State actions
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            done <= 0;
        end else begin
            case (state)
                LOAD: begin
                    // Load input data into internal registers
                    integer i;
                    for (i = 0; i < N; i = i + 1) begin
                        data_real[i] <= data_real_in[i];
                        data_imag[i] <= data_imag_in[i];
                    end
                end

                COMPUTE: begin
                    // Perform butterfly operations
                    data_real[butterfly_count] <= temp_real1[DATA_W-1:0];
                    data_imag[butterfly_count] <= temp_imag1[DATA_W-1:0];

                    data_real[butterfly_count + N/2] <= temp_real2[DATA_W-1:0];
                    data_imag[butterfly_count + N/2] <= temp_imag2[DATA_W-1:0];

                    butterfly_count <= butterfly_count + 1;

                    if (butterfly_count == N/2 - 1) begin
                        butterfly_count <= 0;
                        stage_count <= stage_count + 1;
                    end
                end

                OUTPUT: begin
                    // Assign the computed values to the output
                    integer i;
                    for (i = 0; i < N; i = i + 1) begin
                        data_real_out[i] <= data_real[i] <<< GAIN_W;
                        data_imag_out[i] <= data_imag[i] <<< GAIN_W;
                    end
                end

                DONE: begin
                    done <= 1;
                end
            endcase
        end
    end

endmodule