`timescale 1ns/1ps

// Define the butterfly computation module
module butterfly_unit #(
    parameter DATA_W = 12,
    parameter COEFF_W = 16
) (
    input signed [DATA_W-1:0] ar, ai,    // Real and Imaginary part of first input
    input signed [DATA_W-1:0] br, bi,    // Real and Imaginary part of second input
    input signed [COEFF_W-1:0] w_real, w_imag, // Twiddle factor
    output signed [DATA_W-1:0] out1_real, out1_imag,
    output signed [DATA_W-1:0] out2_real, out2_imag
);
    // Perform butterfly computation
    wire signed [DATA_W+COEFF_W-1:0] br_w_real = br * w_real;
    wire signed [DATA_W+COEFF_W-1:0] bi_w_imag = bi * w_imag;
    wire signed [DATA_W+COEFF_W-1:0] br_w_imag = br * w_imag;
    wire signed [DATA_W+COEFF_W-1:0] bi_w_real = bi * w_real;

    // Output calculations
    assign out1_real = ar + ((br_w_real - bi_w_imag) >>> (COEFF_W-1));
    assign out1_imag = ai + ((br_w_imag + bi_w_real) >>> (COEFF_W-1));
    assign out2_real = ar - ((br_w_real - bi_w_imag) >>> (COEFF_W-1));
    assign out2_imag = ai - ((br_w_imag + bi_w_real) >>> (COEFF_W-1));
endmodule

// Define the FFT/IFFT top module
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

    // Parameters for FFT stages
    localparam STAGES = 4; // log2(N) for N=16

    // State machine states
    typedef enum reg [1:0] {
        STATE_IDLE = 2'b00,
        STATE_LOAD = 2'b01,
        STATE_PROCESS = 2'b10,
        STATE_OUTPUT = 2'b11
    } state_t;

    // Internal Registers
    reg [1:0] current_state, next_state;
    reg [3:0] stage_counter; // To cycle through stages
    reg [3:0] butterfly_counter; // To cycle through butterflies
    reg signed [DATA_W-1:0] data_real [0:N-1];
    reg signed [DATA_W-1:0] data_imag [0:N-1];
    reg signed [COEFF_W-1:0] twiddle_real, twiddle_imag;
    reg signed [DATA_W-1:0] temp_real, temp_imag;
    reg signed [COEFF_W-1:0] twiddle_rom_real [0:N/2-1];
    reg signed [COEFF_W-1:0] twiddle_rom_imag [0:N/2-1];

    // Load twiddle factors into ROM for FFT and IFFT
    initial begin
        // Populate twiddle_rom_real and twiddle_rom_imag based on FFT/IFFT
        // This is a placeholder, actual values should be calculated based on the FFT/IFFT requirements
        twiddle_rom_real[0] = 16'h0001; // Example value
        twiddle_rom_imag[0] = 16'h0001; // Example value
        // ... Populate rest of the ROM
    end

    // State Machine
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            current_state <= STATE_IDLE;
        end else begin
            current_state <= next_state;
        end
    end

    // Next state logic
    always @(*) begin
        case (current_state)
            STATE_IDLE: begin
                if (start) next_state = STATE_LOAD;
                else next_state = STATE_IDLE;
            end
            STATE_LOAD: begin
                next_state = STATE_PROCESS;
            end
            STATE_PROCESS: begin
                if (stage_counter == STAGES && butterfly_counter == (N/2 - 1)) next_state = STATE_OUTPUT;
                else next_state = STATE_PROCESS;
            end
            STATE_OUTPUT: begin
                next_state = STATE_IDLE;
            end
            default: begin
                next_state = STATE_IDLE;
            end
        endcase
    end

    // Control logic for each state
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset logic
            stage_counter <= 0;
            butterfly_counter <= 0;
            done <= 0;
        end else begin
            case (current_state)
                STATE_IDLE: begin
                    done <= 0;
                end
                STATE_LOAD: begin
                    // Load input data into internal registers
                    for (int i = 0; i < N; i = i + 1) begin
                        data_real[i] <= data_real_in[i];
                        data_imag[i] <= data_imag_in[i];
                    end
                    stage_counter <= 0;
                    butterfly_counter <= 0;
                end
                STATE_PROCESS: begin
                    // FFT/IFFT processing logic
                    // Determine twiddle factors based on current stage and butterfly
                    twiddle_real <= twiddle_rom_real[butterfly_counter];
                    twiddle_imag <= mode ? -twiddle_rom_imag[butterfly_counter] : twiddle_rom_imag[butterfly_counter];

                    // Perform butterfly computation
                    butterfly_unit #(
                        .DATA_W(DATA_W),
                        .COEFF_W(COEFF_W)
                    ) butterfly_inst (
                        .ar(data_real[butterfly_counter]),
                        .ai(data_imag[butterfly_counter]),
                        .br(data_real[butterfly_counter + N/2]),
                        .bi(data_imag[butterfly_counter + N/2]),
                        .w_real(twiddle_real),
                        .w_imag(twiddle_imag),
                        .out1_real(temp_real),
                        .out1_imag(temp_imag),
                        .out2_real(data_real[butterfly_counter + N/2]),
                        .out2_imag(data_imag[butterfly_counter + N/2])
                    );

                    // Update data with butterfly results
                    data_real[butterfly_counter] <= temp_real;
                    data_imag[butterfly_counter] <= temp_imag;

                    // Increment counters
                    if (butterfly_counter == (N/2 - 1)) begin
                        butterfly_counter <= 0;
                        stage_counter <= stage_counter + 1;
                    end else begin
                        butterfly_counter <= butterfly_counter + 1;
                    end
                end
                STATE_OUTPUT: begin
                    // Output results with appropriate scaling
                    for (int i = 0; i < N; i = i + 1) begin
                        data_real_out[i] <= data_real[i] >>> GAIN_W;
                        data_imag_out[i] <= data_imag[i] >>> GAIN_W;
                    end
                    done <= 1;
                end
            endcase
        end
    end
endmodule