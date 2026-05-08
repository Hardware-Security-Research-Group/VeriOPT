`timescale 1ns/1ns

// Butterfly Unit Module
module butterfly_unit #(
    parameter DATA_W = 12,
    parameter COEFF_W = 16,
    parameter GAIN_W = 4
) (
    input signed [DATA_W-1:0] data_real_a,
    input signed [DATA_W-1:0] data_imag_a,
    input signed [DATA_W-1:0] data_real_b,
    input signed [DATA_W-1:0] data_imag_b,
    input signed [COEFF_W-1:0] twiddle_real,
    input signed [COEFF_W-1:0] twiddle_imag,
    input mode, // 0: FFT, 1: IFFT
    output signed [DATA_W+GAIN_W-1:0] out_real_a,
    output signed [DATA_W+GAIN_W-1:0] out_imag_a,
    output signed [DATA_W+GAIN_W-1:0] out_real_b,
    output signed [DATA_W+GAIN_W-1:0] out_imag_b
);
    // Butterfly computation logic
    wire signed [DATA_W+COEFF_W-1:0] temp_real;
    wire signed [DATA_W+COEFF_W-1:0] temp_imag;
    
    // Corrected arithmetic operations with proper parentheses for precedence
    assign temp_real = (data_real_b * twiddle_real) - (data_imag_b * ((mode) ? -twiddle_imag : twiddle_imag));
    assign temp_imag = (data_real_b * ((mode) ? -twiddle_imag : twiddle_imag)) + (data_imag_b * twiddle_real);
    
    // Ensure outputs are correctly assigned with the right width
    assign out_real_a = data_real_a + (temp_real >>> (COEFF_W-1));
    assign out_imag_a = data_imag_a + (temp_imag >>> (COEFF_W-1));
    assign out_real_b = data_real_a - (temp_real >>> (COEFF_W-1));
    assign out_imag_b = data_imag_a - (temp_imag >>> (COEFF_W-1));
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

    // Parameters and constants
    localparam STAGES = 4; // log2(16) = 4
    localparam IDLE = 2'd0, LOAD = 2'd1, COMPUTE = 2'd2, OUTPUT = 2'd3;

    // Registers and wires
    reg [1:0] state;
    reg [3:0] butterfly_stage;
    reg [3:0] butterfly_counter;

    // Twiddle factor ROM
    reg signed [COEFF_W-1:0] twiddle_rom_real [0:N/2-1];
    reg signed [COEFF_W-1:0] twiddle_rom_imag [0:N/2-1];

    reg signed [DATA_W+GAIN_W-1:0] data_real [0:N-1];
    reg signed [DATA_W+GAIN_W-1:0] data_imag [0:N-1];

    wire signed [DATA_W+GAIN_W-1:0] out_real_a, out_imag_a, out_real_b, out_imag_b;

    // Initialize the twiddle factor ROM
    initial begin
        // Precomputed twiddle factors for N = 16
        twiddle_rom_real[0] = 16'h4000; twiddle_rom_imag[0] = 16'h0000; // W_0
        twiddle_rom_real[1] = 16'h2D41; twiddle_rom_imag[1] = -16'h2D41; // W_1
        twiddle_rom_real[2] = 16'h0000; twiddle_rom_imag[2] = -16'h4000; // W_2
        twiddle_rom_real[3] = -16'h2D41; twiddle_rom_imag[3] = -16'h2D41; // W_3
        twiddle_rom_real[4] = -16'h4000; twiddle_rom_imag[4] = 16'h0000; // W_4
        twiddle_rom_real[5] = -16'h2D41; twiddle_rom_imag[5] = 16'h2D41; // W_5
        twiddle_rom_real[6] = 16'h0000; twiddle_rom_imag[6] = 16'h4000; // W_6
        twiddle_rom_real[7] = 16'h2D41; twiddle_rom_imag[7] = 16'h2D41; // W_7
    end

    // FSM for control logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
            butterfly_stage <= 0;
            butterfly_counter <= 0;
            done <= 0;
        end else begin
            case (state)
                IDLE: begin
                    done <= 0;
                    if (start) state <= LOAD;
                end
                LOAD: begin
                    // Load input data into buffers
                    integer i;
                    for (i = 0; i < N; i = i + 1) begin
                        data_real[i] <= data_real_in[i];
                        data_imag[i] <= data_imag_in[i];
                    end
                    butterfly_stage <= 0;
                    butterfly_counter <= 0;
                    state <= COMPUTE;
                end
                COMPUTE: begin
                    // Perform butterfly operations
                    if (butterfly_counter < (N >> 1)) begin
                        // Instantiate and use the butterfly unit
                        // Ensure butterfly unit is properly instantiated and connected
                        butterfly_unit #(.DATA_W(DATA_W), .COEFF_W(COEFF_W), .GAIN_W(GAIN_W)) butterfly_u (
                            .data_real_a(data_real[butterfly_counter]),
                            .data_imag_a(data_imag[butterfly_counter]),
                            .data_real_b(data_real[butterfly_counter + (N >> 1)]),
                            .data_imag_b(data_imag[butterfly_counter + (N >> 1)]),
                            .twiddle_real(twiddle_rom_real[butterfly_counter]),
                            .twiddle_imag(twiddle_rom_imag[butterfly_counter]),
                            .mode(mode),
                            .out_real_a(out_real_a),
                            .out_imag_a(out_imag_a),
                            .out_real_b(out_real_b),
                            .out_imag_b(out_imag_b)
                        );

                        // Update the buffer with butterfly results
                        data_real[butterfly_counter] <= out_real_a;
                        data_imag[butterfly_counter] <= out_imag_a;
                        data_real[butterfly_counter + (N >> 1)] <= out_real_b;
                        data_imag[butterfly_counter + (N >> 1)] <= out_imag_b;
                        butterfly_counter <= butterfly_counter + 1;
                    end else begin
                        butterfly_counter <= 0;
                        butterfly_stage <= butterfly_stage + 1;
                        if (butterfly_stage == STAGES) state <= OUTPUT;
                    end
                end
                OUTPUT: begin
                    // Output the final results
                    integer j;
                    for (j = 0; j < N; j = j + 1) begin
                        data_real_out[j] <= data_real[j];
                        data_imag_out[j] <= data_imag[j];
                    end
                    done <= 1;
                    state <= IDLE;
                end
            endcase
        end
    end

endmodule