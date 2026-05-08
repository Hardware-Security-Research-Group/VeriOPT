`timescale 1ns/1ps

// Butterfly Unit Module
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
    output signed [DATA_W:0] out_real,
    output signed [DATA_W:0] out_imag
);
    // Perform complex multiplication and addition for butterfly
    wire signed [DATA_W:0] temp_real, temp_imag;
    assign temp_real = (b_real * twiddle_real - b_imag * twiddle_imag) >>> COEFF_W;
    assign temp_imag = (b_real * twiddle_imag + b_imag * twiddle_real) >>> COEFF_W;
    assign out_real = a_real + temp_real;
    assign out_imag = a_imag + temp_imag;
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
    output reg signed [DATA_W+GAIN_W-1:0] data_real_out [0:N-1], // Changed to reg
    output reg signed [DATA_W+GAIN_W-1:0] data_imag_out [0:N-1], // Changed to reg
    output done
);

    // Initial Setup
    reg [3:0] state; // FSM state
    reg [3:0] stage; // Current stage of FFT
    reg [3:0] butterfly_index; // Current butterfly index
    reg done_reg; // Register for done signal
    reg signed [DATA_W+GAIN_W-1:0] data_real [0:N-1];
    reg signed [DATA_W+GAIN_W-1:0] data_imag [0:N-1];

    // Twiddle factor ROM
    reg signed [COEFF_W-1:0] twiddle_rom_real [0:N/2-1];
    reg signed [COEFF_W-1:0] twiddle_rom_imag [0:N/2-1];

    // Load twiddle factors (example values, replace with actual coefficients)
    initial begin
        // Load FFT twiddle factors
        twiddle_rom_real[0] = 16'h4000; // cos(0)
        twiddle_rom_imag[0] = 16'h0000; // sin(0)
        // Add remaining twiddle factor values...
    end

    // Butterfly computation wires
    wire signed [DATA_W+GAIN_W-1:0] a_real, a_imag, b_real, b_imag;
    wire signed [DATA_W+GAIN_W-1:0] out_real, out_imag;

    butterfly_unit #(.DATA_W(DATA_W), .COEFF_W(COEFF_W)) butterfly_inst (
        .a_real(data_real[2*butterfly_index][DATA_W-1:0]),  // Sliced to DATA_W
        .a_imag(data_imag[2*butterfly_index][DATA_W-1:0]),  // Sliced to DATA_W
        .b_real(data_real[2*butterfly_index+1][DATA_W-1:0]), // Sliced to DATA_W
        .b_imag(data_imag[2*butterfly_index+1][DATA_W-1:0]), // Sliced to DATA_W
        .twiddle_real(twiddle_rom_real[butterfly_index]),
        .twiddle_imag(twiddle_rom_imag[butterfly_index]),
        .out_real(out_real),
        .out_imag(out_imag)
    );

    // FSM Design
    localparam IDLE = 0, LOAD = 1, COMPUTE = 2, WRITE_BACK = 3, DONE = 4;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset all registers and FSM state
            state <= IDLE;
            stage <= 0;
            butterfly_index <= 0;
            done_reg <= 0;
        end else begin
            case (state)
                IDLE: begin
                    if (start) state <= LOAD;
                end

                LOAD: begin
                    // Load Input Data
                    integer i;
                    for (i = 0; i < N; i = i + 1) begin
                        data_real[i] <= data_real_in[i];
                        data_imag[i] <= data_imag_in[i];
                    end
                    state <= COMPUTE;
                end

                COMPUTE: begin
                    // Butterfly Computation
                    if (butterfly_index < N/2) begin
                        // Calculate butterfly outputs
                        data_real[2*butterfly_index] <= out_real;
                        data_imag[2*butterfly_index] <= out_imag;
                        butterfly_index <= butterfly_index + 1;
                    end else begin
                        butterfly_index <= 0;
                        if (stage < $clog2(N)-1) begin
                            stage <= stage + 1;
                        end else begin
                            state <= WRITE_BACK;
                        end
                    end
                end

                WRITE_BACK: begin
                    // Write Output Data
                    integer j;
                    for (j = 0; j < N; j = j + 1) begin
                        data_real_out[j] <= data_real[j]; // Assign to reg
                        data_imag_out[j] <= data_imag[j]; // Assign to reg
                    end
                    state <= DONE;
                end

                DONE: begin
                    // Completion Signal
                    done_reg <= 1;
                    if (!start) state <= IDLE;
                end
            endcase
        end
    end

    assign done = done_reg;

endmodule