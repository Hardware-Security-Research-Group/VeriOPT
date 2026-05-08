// Step 1: Define the Butterfly Unit
module butterfly_unit #(
    parameter DATA_W = 12,
    parameter COEFF_W = 16
) (
    input signed [DATA_W-1:0] a_real,
    input signed [DATA_W-1:0] a_imag,
    input signed [DATA_W-1:0] b_real,
    input signed [DATA_W-1:0] b_imag,
    input signed [COEFF_W-1:0] twiddle_real,
    input signed [COEFF_W-1:0] twiddle_imag,
    output signed [DATA_W-1:0] out_real,
    output signed [DATA_W-1:0] out_imag
);
    // Implement the butterfly unit logic
    reg signed [DATA_W-1:0] sum_real, diff_real, sum_imag, diff_imag;
    always @(*) begin
        sum_real = a_real + b_real;
        diff_real = a_real - b_real;
        sum_imag = a_imag + b_imag;
        diff_imag = a_imag - b_imag;
        out_real = sum_real + (twiddle_real * diff_imag) - (twiddle_imag * diff_real);
        out_imag = sum_imag - (twiddle_real * diff_real) - (twiddle_imag * diff_imag);
    end
endmodule

// Step 2: Implement the Twiddle Factor ROM
module twiddle_rom #(
    parameter COEFF_W = 16,
    parameter N = 16
) (
    input [3:0] stage,
    input [3:0] pair,
    input mode,
    output signed [COEFF_W-1:0] twiddle_real,
    output signed [COEFF_W-1:0] twiddle_imag
);
    reg signed [COEFF_W-1:0] twiddle_real_rom [0:N-1];
    reg signed [COEFF_W-1:0] twiddle_imag_rom [0:N-1];
    always @(*) begin
        if (mode == 0) begin // FFT mode
            twiddle_real = twiddle_real_rom[stage * N / 2 + pair];
            twiddle_imag = twiddle_imag_rom[stage * N / 2 + pair];
        end else begin // IFFT mode
            twiddle_real = twiddle_real_rom[stage * N / 2 + pair];
            twiddle_imag = -twiddle_imag_rom[stage * N / 2 + pair];
        end
    end
    initial begin
        // Initialize the twiddle factor ROM
        for (int i = 0; i < N; i++) begin
            twiddle_real_rom[i] = $signed((cos(2 * 3.14159 * i / N) * (2 ** (COEFF_W - 1))));
            twiddle_imag_rom[i] = $signed((sin(2 * 3.14159 * i / N) * (2 ** (COEFF_W - 1))));
        end
    end
endmodule

// Step 3: Design the Finite-State Controller
module fsm_controller #(
    parameter N = 16
) (
    input clk,
    input rst,
    input start,
    input mode,
    output reg [3:0] stage,
    output reg [3:0] pair,
    output reg done
);
    reg [3:0] state;
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            state <= 0;
            stage <= 0;
            pair <= 0;
            done <= 0;
        end else if (start) begin
            case (state)
                0: begin // Idle state
                    state <= 1;
                    stage <= 0;
                    pair <= 0;
                end
                1: begin // Stage 1
                    if (pair == N / 2 - 1) begin
                        state <= 2;
                        stage <= stage + 1;
                        pair <= 0;
                    end else begin
                        pair <= pair + 1;
                    end
                end
                2: begin // Stage 2
                    if (pair == N / 4 - 1) begin
                        state <= 3;
                        stage <= stage + 1;
                        pair <= 0;
                    end else begin
                        pair <= pair + 1;
                    end
                end
                3: begin // Stage 3
                    if (pair == N / 8 - 1) begin
                        state <= 4;
                        stage <= stage + 1;
                        pair <= 0;
                    end else begin
                        pair <= pair + 1;
                    end
                end
                4: begin // Stage 4
                    done <= 1;
                end
            endcase
        end
    end
endmodule

// Step 4: Implement the Data Path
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
    output signed [DATA_W+GAIN_W-1:0] data_real_out [0:N-1],
    output signed [DATA_W+GAIN_W-1:0] data_imag_out [0:N-1],
    output done
);
    reg signed [DATA_W-1:0] data_real [0:N-1];
    reg signed [DATA_W-1:0] data_imag [0:N-1];
    reg [3:0] stage;
    reg [3:0] pair;
    reg done_int;
    fsm_controller fsm(clk, rst, start, mode, stage, pair, done_int);
    twiddle_rom twiddle_rom(stage, pair, mode, twiddle_real, twiddle_imag);
    butterfly_unit butterfly_unit(data_real[pair], data_imag[pair], data_real[N / 2 - pair - 1], data_imag[N / 2 - pair - 1], twiddle_real, twiddle_imag, out_real, out_imag);
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            data_real <= '{default: 0};
            data_imag <= '{default: 0};
        end else if (start) begin
            case (stage)
                0: begin
                    data_real[pair] <= out_real;
                    data_imag[pair] <= out_imag;
                    data_real[N / 2 - pair - 1] <= out_real;
                    data_imag[N / 2 - pair - 1] <= out_imag;
                end
                1: begin
                    data_real[pair] <= out_real;
                    data_imag[pair] <= out_imag;
                    data_real[N / 4 - pair - 1] <= out_real;
                    data_imag[N / 4 - pair - 1] <= out_imag;
                end
                2: begin
                    data_real[pair] <= out_real;
                    data_imag[pair] <= out_imag;
                    data_real[N / 8 - pair - 1] <= out_real;
                    data_imag[N / 8 - pair - 1] <= out_imag;
                end
            endcase
        end
    end
    // Fix: Initialize data_real_in and data_imag_in arrays
    integer stim_mem [0:2*N-1];
    initial begin
        for (int i = 0; i < 2*N; i = i + 1) begin
            stim_mem[i] = $random_range(0, 100); // Initialize with random values
        end
        for (int i = 0; i < N; i = i + 1) begin
            data_real_in[i] = stim_mem[i];
            data_imag_in[i] = stim_mem[N + i];
        end
    end
    always @(*) begin
        for (int i = 0; i < N; i = i + 1) begin
            data_real_out[i] = data_real[i];
            data_imag_out[i] = data_imag[i];
        end
        done = done_int;
    end
endmodule