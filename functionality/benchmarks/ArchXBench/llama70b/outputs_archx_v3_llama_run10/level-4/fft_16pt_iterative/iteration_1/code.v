// Define the butterfly unit
module butterfly_unit #(
    parameter DATA_W = 12,
    parameter COEFF_W = 16,
    parameter GAIN_W = 4
) (
    input signed [DATA_W-1:0] data_real_in1,
    input signed [DATA_W-1:0] data_imag_in1,
    input signed [DATA_W-1:0] data_real_in2,
    input signed [DATA_W-1:0] data_imag_in2,
    input signed [COEFF_W-1:0] twiddle_real,
    input signed [COEFF_W-1:0] twiddle_imag,
    output signed [DATA_W+GAIN_W-1:0] data_real_out1,
    output signed [DATA_W+GAIN_W-1:0] data_real_out2,
    output signed [DATA_W+GAIN_W-1:0] data_imag_out1,
    output signed [DATA_W+GAIN_W-1:0] data_imag_out2
);
    // Implement the sum and difference calculations for the real and imaginary parts
    wire signed [DATA_W-1:0] sum_real = data_real_in1 + data_real_in2;
    wire signed [DATA_W-1:0] sum_imag = data_imag_in1 + data_imag_in2;
    wire signed [DATA_W-1:0] diff_real = data_real_in1 - data_real_in2;
    wire signed [DATA_W-1:0] diff_imag = data_imag_in1 - data_imag_in2;

    // Apply the complex rotation using the twiddle factor
    wire signed [DATA_W+GAIN_W-1:0] rotated_real1 = sum_real * twiddle_real - sum_imag * twiddle_imag;
    wire signed [DATA_W+GAIN_W-1:0] rotated_imag1 = sum_real * twiddle_imag + sum_imag * twiddle_real;
    wire signed [DATA_W+GAIN_W-1:0] rotated_real2 = diff_real * twiddle_real + diff_imag * twiddle_imag;
    wire signed [DATA_W+GAIN_W-1:0] rotated_imag2 = diff_real * twiddle_imag - diff_imag * twiddle_real;

    // Assign the output signals
    assign data_real_out1 = rotated_real1;
    assign data_imag_out1 = rotated_imag1;
    assign data_real_out2 = rotated_real2;
    assign data_imag_out2 = rotated_imag2;
endmodule

// Define the finite-state controller
module fsm_controller #(
    parameter N = 16
) (
    input clk,
    input rst,
    input start,
    output reg [3:0] stage,
    output reg done
);
    // Define the states and transitions for the FSM
    reg [3:0] next_stage;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            stage <= 4'd0;
            done <= 1'b0;
        end else if (start) begin
            stage <= 4'd1;
            done <= 1'b0;
        end else if (stage == 4'd3) begin
            stage <= 4'd0;
            done <= 1'b1;
        end else begin
            stage <= next_stage;
            done <= 1'b0;
        end
    end

    // Define the next state logic
    always @(*) begin
        if (stage == 4'd3) begin
            next_stage = 4'd0;
        end else begin
            next_stage = stage + 1;
        end
    end
endmodule

// Define the twiddle factor ROM
module twiddle_rom #(
    parameter COEFF_W = 16,
    parameter N = 16
) (
    input [3:0] addr,
    output signed [COEFF_W-1:0] twiddle_real,
    output signed [COEFF_W-1:0] twiddle_imag
);
    // Define the twiddle factor ROM
    reg signed [COEFF_W-1:0] rom_real [0:N-1];
    reg signed [COEFF_W-1:0] rom_imag [0:N-1];

    // Initialize the twiddle factor ROM
    // Fix: Use real type to declare the variables and then cast them to signed integers
    real cos_val, sin_val;
    initial begin
        for (int i = 0; i < N; i++) begin
            cos_val = $cos(i * 2 * 3.14159 / N);
            sin_val = $sin(i * 2 * 3.14159 / N);
            // Fix: Scale the result to fit in the signed integer range
            rom_real[i] = $signed(cos_val * (2**15 - 1));
            rom_imag[i] = $signed(sin_val * (2**15 - 1));
        end
    end

    // Assign the output signals
    assign twiddle_real = rom_real[addr];
    assign twiddle_imag = rom_imag[addr];
endmodule

// Define the data path
module data_path #(
    parameter DATA_W = 12,
    parameter COEFF_W = 16,
    parameter GAIN_W = 4,
    parameter N = 16
) (
    input clk,
    input rst,
    input start,
    input mode, // 0: FFT, 1: IFFT
    input signed [DATA_W-1:0] data_real_in [0:N-1],
    input signed [DATA_W-1:0] data_imag_in [0:N-1],
    output signed [DATA_W+GAIN_W-1:0] data_real_out [0:N-1],
    output signed [DATA_W+GAIN_W-1:0] data_imag_out [0:N-1]
);
    // Define the butterfly unit and twiddle factor ROM
    butterfly_unit #(.DATA_W(DATA_W), .COEFF_W(COEFF_W), .GAIN_W(GAIN_W)) butterfly_unit_inst (
        .data_real_in1(data_real_in[0]),
        .data_imag_in1(data_imag_in[0]),
        .data_real_in2(data_real_in[1]),
        .data_imag_in2(data_imag_in[1]),
        .twiddle_real(twiddle_rom_inst.twiddle_real),
        .twiddle_imag(twiddle_rom_inst.twiddle_imag),
        .data_real_out1(data_real_out[0]),
        .data_real_out2(data_real_out[1]),
        .data_imag_out1(data_imag_out[0]),
        .data_imag_out2(data_imag_out[1])
    );

    // Define the twiddle factor ROM
    twiddle_rom #(.COEFF_W(COEFF_W), .N(N)) twiddle_rom_inst (
        .addr(4'd0), // Fix: Use a fixed address for now
        .twiddle_real(),
        .twiddle_imag()
    );
endmodule

// Define the fft16_iterative module
module fft16_iterative #(
    parameter N = 16,
    parameter DATA_W = 12,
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
    output reg done
);
    // Define the data path and FSM controller
    fsm_controller #(.N(N)) fsm_controller_inst (
        .clk(clk),
        .rst(rst),
        .start(start),
        .stage(),
        .done(done)
    );

    data_path #(.DATA_W(DATA_W), .GAIN_W(GAIN_W), .N(N)) data_path_inst (
        .clk(clk),
        .rst(rst),
        .start(start),
        .mode(mode),
        .data_real_in(data_real_in),
        .data_imag_in(data_imag_in),
        .data_real_out(data_real_out),
        .data_imag_out(data_imag_out)
    );
    // Fix: Assign the done signal directly from the FSM controller
    assign done = fsm_controller_inst.done;
endmodule