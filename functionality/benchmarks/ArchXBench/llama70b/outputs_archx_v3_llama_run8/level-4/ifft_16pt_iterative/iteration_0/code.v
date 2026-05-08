// Step 9: Define the parameters and constants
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
    output signed [DATA_W+GAIN_W-1:0] real_out1,
    output signed [DATA_W+GAIN_W-1:0] imag_out1,
    output signed [DATA_W+GAIN_W-1:0] real_out2,
    output signed [DATA_W+GAIN_W-1:0] imag_out2
);

    // Step 1: Define the Butterfly Unit
    // Calculate sum and difference for real and imaginary parts
    wire signed [DATA_W+GAIN_W-1:0] real_sum = real_in1 + real_in2;
    wire signed [DATA_W+GAIN_W-1:0] real_diff = real_in1 - real_in2;
    wire signed [DATA_W+GAIN_W-1:0] imag_sum = imag_in1 + imag_in2;
    wire signed [DATA_W+GAIN_W-1:0] imag_diff = imag_in1 - imag_in2;

    // Apply complex rotation using twiddle factor
    assign real_out1 = real_sum;
    assign imag_out1 = imag_sum;
    assign real_out2 = real_diff * twiddle_real - imag_diff * twiddle_imag;
    assign imag_out2 = real_diff * twiddle_imag + imag_diff * twiddle_real;

endmodule

// Step 3: Implement the Twiddle Factor ROM
module twiddle_rom #(
    parameter COEFF_W = 16,
    parameter N = 16
) (
    input [3:0] addr,
    input mode, // 0: FFT, 1: IFFT
    output signed [COEFF_W-1:0] twiddle_real,
    output signed [COEFF_W-1:0] twiddle_imag
);

    // Define twiddle factors for FFT
    reg signed [COEFF_W-1:0] fft_twiddles [0:N/2-1];
    initial begin
        fft_twiddles[0] = 16'd16384; // cos(0)
        fft_twiddles[1] = 16'd16384; // cos(22.5)
        fft_twiddles[2] = 16'd12288; // cos(45)
        fft_twiddles[3] = 16'd8192; // cos(67.5)
        fft_twiddles[4] = 16'd0; // cos(90)
        fft_twiddles[5] = -16'd8192; // cos(112.5)
        fft_twiddles[6] = -16'd12288; // cos(135)
        fft_twiddles[7] = -16'd16384; // cos(157.5)
    end

    // Define twiddle factors for IFFT
    reg signed [COEFF_W-1:0] ifft_twiddles [0:N/2-1];
    initial begin
        ifft_twiddles[0] = 16'd16384; // cos(0)
        ifft_twiddles[1] = 16'd16384; // cos(22.5)
        ifft_twiddles[2] = 16'd12288; // cos(45)
        ifft_twiddles[3] = 16'd8192; // cos(67.5)
        ifft_twiddles[4] = 16'd0; // cos(90)
        ifft_twiddles[5] = -16'd8192; // cos(112.5)
        ifft_twiddles[6] = -16'd12288; // cos(135)
        ifft_twiddles[7] = -16'd16384; // cos(157.5)
    end

    // Select twiddle factors based on mode
    always @(*) begin
        if (mode) begin
            twiddle_real = ifft_twiddles[addr];
            twiddle_imag = -ifft_twiddles[addr];
        end else begin
            twiddle_real = fft_twiddles[addr];
            twiddle_imag = fft_twiddles[addr];
        end
    end

endmodule

// Step 2: Design the Finite-State Controller
module fsm_controller #(
    parameter N = 16
) (
    input clk,
    input rst,
    input start,
    output reg [3:0] stage,
    output reg done
);

    // Define states for FSM
    reg [3:0] state;

    // Initialize state to idle
    initial state = 4'd0;

    // Define state transitions
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            state <= 4'd0;
            stage <= 4'd0;
            done <= 1'b0;
        end else if (start) begin
            state <= 4'd1;
            stage <= 4'd0;
            done <= 1'b0;
        end else if (state == 4'd1) begin
            if (stage == 4'd4) begin
                state <= 4'd0;
                done <= 1'b1;
            end else begin
                stage <= stage + 1'b1;
            end
        end
    end

endmodule

// Step 8: Assemble the Top-Level Module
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

    // Step 4: Implement the Input and Output Interfaces
    reg signed [DATA_W-1:0] real_in [0:N-1];
    reg signed [DATA_W-1:0] imag_in [0:N-1];
    reg signed [DATA_W+GAIN_W-1:0] real_out [0:N-1];
    reg signed [DATA_W+GAIN_W-1:0] imag_out [0:N-1];

    // Initialize input and output registers
    initial begin
        for (int i = 0; i < N; i++) begin
            real_in[i] = data_real_in[i];
            imag_in[i] = data_imag_in[i];
            real_out[i] = 0;
            imag_out[i] = 0;
        end
    end

    // Step 5: Implement the Iterative FFT/IFFT Algorithm
    fsm_controller fsm (
        .clk(clk),
        .rst(rst),
        .start(start),
        .stage(stage),
        .done(done)
    );

    twiddle_rom twiddle (
        .addr(stage),
        .mode(mode),
        .twiddle_real(twiddle_real),
        .twiddle_imag(twiddle_imag)
    );

    // Instantiate multiple butterfly units
    butterfly_unit butterfly1 (
        .real_in1(real_in[0]),
        .imag_in1(imag_in[0]),
        .real_in2(real_in[1]),
        .imag_in2(imag_in[1]),
        .twiddle_real(twiddle_real),
        .twiddle_imag(twiddle_imag),
        .real_out1(real_out[0]),
        .imag_out1(imag_out[0]),
        .real_out2(real_out[1]),
        .imag_out2(imag_out[1])
    );

    butterfly_unit butterfly2 (
        .real_in1(real_in[2]),
        .imag_in1(imag_in[2]),
        .real_in2(real_in[3]),
        .imag_in2(imag_in[3]),
        .twiddle_real(twiddle_real),
        .twiddle_imag(twiddle_imag),
        .real_out1(real_out[2]),
        .imag_out1(imag_out[2]),
        .real_out2(real_out[3]),
        .imag_out2(imag_out[3])
    );

    butterfly_unit butterfly3 (
        .real_in1(real_in[4]),
        .imag_in1(imag_in[4]),
        .real_in2(real_in[5]),
        .imag_in2(imag_in[5]),
        .twiddle_real(twiddle_real),
        .twiddle_imag(twiddle_imag),
        .real_out1(real_out[4]),
        .imag_out1(imag_out[4]),
        .real_out2(real_out[5]),
        .imag_out2(imag_out[5])
    );

    butterfly_unit butterfly4 (
        .real_in1(real_in[6]),
        .imag_in1(imag_in[6]),
        .real_in2(real_in[7]),
        .imag_in2(imag_in[7]),
        .twiddle_real(twiddle_real),
        .twiddle_imag(twiddle_imag),
        .real_out1(real_out[6]),
        .imag_out1(imag_out[6]),
        .real_out2(real_out[7]),
        .imag_out2(imag_out[7])
    );

    butterfly_unit butterfly5 (
        .real_in1(real_in[8]),
        .imag_in1(imag_in[8]),
        .real_in2(real_in[9]),
        .imag_in2(imag_in[9]),
        .twiddle_real(twiddle_real),
        .twiddle_imag(twiddle_imag),
        .real_out1(real_out[8]),
        .imag_out1(imag_out[8]),
        .real_out2(real_out[9]),
        .imag_out2(imag_out[9])
    );

    butterfly_unit butterfly6 (
        .real_in1(real_in[10]),
        .imag_in1(imag_in[10]),
        .real_in2(real_in[11]),
        .imag_in2(imag_in[11]),
        .twiddle_real(twiddle_real),
        .twiddle_imag(twiddle_imag),
        .real_out1(real_out[10]),
        .imag_out1(imag_out[10]),
        .real_out2(real_out[11]),
        .imag_out2(imag_out[11])
    );

    butterfly_unit butterfly7 (
        .real_in1(real_in[12]),
        .imag_in1(imag_in[12]),
        .real_in2(real_in[13]),
        .imag_in2(imag_in[13]),
        .twiddle_real(twiddle_real),
        .twiddle_imag(twiddle_imag),
        .real_out1(real_out[12]),
        .imag_out1(imag_out[12]),
        .real_out2(real_out[13]),
        .imag_out2(imag_out[13])
    );

    butterfly_unit butterfly8 (
        .real_in1(real_in[14]),
        .imag_in1(imag_in[14]),
        .real_in2(real_in[15]),
        .imag_in2(imag_in[15]),
        .twiddle_real(twiddle_real),
        .twiddle_imag(twiddle_imag),
        .real_out1(real_out[14]),
        .imag_out1(imag_out[14]),
        .real_out2(real_out[15]),
        .imag_out2(imag_out[15])
    );

    // Step 6: Implement the Mode Selection (FFT/IFFT)
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            for (int i = 0; i < N; i++) begin
                real_in[i] <= data_real_in[i];
                imag_in[i] <= data_imag_in[i];
            end
        end else if (start) begin
            // Perform FFT or IFFT based on mode
            if (mode) begin
                // IFFT
                for (int i = 0; i < N; i++) begin
                    real_in[i] <= real_out[i];
                    imag_in[i] <= imag_out[i];
                end
            end else begin
                // FFT
                for (int i = 0; i < N; i++) begin
                    real_in[i] <= real_out[i];
                    imag_in[i] <= imag_out[i];
                end
            end
        end
    end

    // Step 7: Implement the Done Signal
    assign done = fsm.done;

    // Assign output signals
    assign data_real_out = real_out;
    assign data_imag_out = imag_out;

endmodule

// Step 10: Test and Verify the Design (Not included in this code block, but it should be added for testing and verification purposes)