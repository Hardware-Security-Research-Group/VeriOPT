// Step 1: Define the butterfly unit
module butterfly_unit #(
    parameter DATA_W = 12,
    parameter COEFF_W = 16
) (
    input signed [DATA_W-1:0] real_in1,
    input signed [DATA_W-1:0] imag_in1,
    input signed [DATA_W-1:0] real_in2,
    input signed [DATA_W-1:0] imag_in2,
    input signed [COEFF_W-1:0] twiddle_real,
    input signed [COEFF_W-1:0] twiddle_imag,
    output signed [DATA_W+4-1:0] real_out1,
    output signed [DATA_W+4-1:0] imag_out1,
    output signed [DATA_W+4-1:0] real_out2,
    output signed [DATA_W+4-1:0] imag_out2
);
    // Compute sum and difference of inputs
    wire signed [DATA_W-1:0] sum_real = real_in1 + real_in2;
    wire signed [DATA_W-1:0] diff_real = real_in1 - real_in2;
    wire signed [DATA_W-1:0] sum_imag = imag_in1 + imag_in2;
    wire signed [DATA_W-1:0] diff_imag = imag_in1 - imag_in2;

    // Apply complex rotation using twiddle factor
    wire signed [DATA_W+4-1:0] rotated_real1 = sum_real;
    wire signed [DATA_W+4-1:0] rotated_imag1 = sum_imag;
    wire signed [DATA_W+4-1:0] rotated_real2 = (diff_real * twiddle_real) - (diff_imag * twiddle_imag);
    wire signed [DATA_W+4-1:0] rotated_imag2 = (diff_real * twiddle_imag) + (diff_imag * twiddle_real);

    // Assign outputs
    assign real_out1 = rotated_real1;
    assign imag_out1 = rotated_imag1;
    assign real_out2 = rotated_real2;
    assign imag_out2 = rotated_imag2;
endmodule

// Step 3: Define the twiddle factor ROM
module twiddle_rom #(
    parameter N = 16,
    parameter COEFF_W = 16
) (
    input [3:0] stage,
    input [3:0] index,
    output signed [COEFF_W-1:0] twiddle_real,
    output signed [COEFF_W-1:0] twiddle_imag
);
    // Define twiddle factors for each stage and index
    reg signed [COEFF_W-1:0] twiddle_factors [0:N-1];

    // Initialize twiddle factors
    initial begin
        twiddle_factors[0] = 16'd1;
        twiddle_factors[1] = 16'd1;
        twiddle_factors[2] = 16'd1;
        twiddle_factors[3] = 16'd1;
        twiddle_factors[4] = 16'd1;
        twiddle_factors[5] = 16'd1;
        twiddle_factors[6] = 16'd1;
        twiddle_factors[7] = 16'd1;
        twiddle_factors[8] = 16'd1;
        twiddle_factors[9] = 16'd1;
        twiddle_factors[10] = 16'd1;
        twiddle_factors[11] = 16'd1;
        twiddle_factors[12] = 16'd1;
        twiddle_factors[13] = 16'd1;
        twiddle_factors[14] = 16'd1;
        twiddle_factors[15] = 16'd1;
    end

    // Assign twiddle factor output
    assign twiddle_real = twiddle_factors[stage * 4 + index];
    assign twiddle_imag = 0;
endmodule

// Step 2: Define the finite-state controller
module fsm_controller #(
    parameter N = 16
) (
    input clk,
    input rst,
    input start,
    input mode,
    output reg [3:0] stage,
    output reg [3:0] index,
    output reg done
);
    // Define states
    reg [1:0] state;

    // Define next state logic
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            state <= 2'd0;
            stage <= 4'd0;
            index <= 4'd0;
            done <= 1'd0;
        end else if (start) begin
            case (state)
                2'd0: begin
                    state <= 2'd1;
                    stage <= 4'd0;
                    index <= 4'd0;
                end
                2'd1: begin
                    if (stage == N - 1) begin
                        state <= 2'd2;
                        done <= 1'd1;
                    end else begin
                        state <= 2'd1;
                        stage <= stage + 1;
                        index <= 4'd0;
                    end
                end
                2'd2: begin
                    state <= 2'd2;
                end
            endcase
        end
    end
endmodule

// Step 4: Define the input and output interfaces
module fft16_iterative #(
    parameter N = 16,
    parameter DATA_W = 12,
    parameter COEFF_W = 16,
    parameter GAIN_W = 4
) (
    input clk,
    input rst,
    input start,
    input mode,
    input signed [DATA_W-1:0] data_real_in [0:N-1],
    input signed [DATA_W-1:0] data_imag_in [0:N-1],
    output signed [DATA_W+GAIN_W-1:0] data_real_out [0:N-1],
    output signed [DATA_W+GAIN_W-1:0] data_imag_out [0:N-1],
    output done
);
    // Step 5: Implement the iterative FFT/IFFT computation
    reg signed [DATA_W-1:0] real_in1 [0:N-1];
    reg signed [DATA_W-1:0] imag_in1 [0:N-1];
    reg signed [DATA_W-1:0] real_in2 [0:N-1];
    reg signed [DATA_W-1:0] imag_in2 [0:N-1];
    reg signed [DATA_W+4-1:0] real_out1 [0:N-1];
    reg signed [DATA_W+4-1:0] imag_out1 [0:N-1];
    reg signed [DATA_W+4-1:0] real_out2 [0:N-1];
    reg signed [DATA_W+4-1:0] imag_out2 [0:N-1];

    // Initialize input data
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            for (int i = 0; i < N; i++) begin
                real_in1[i] <= data_real_in[i];
                imag_in1[i] <= data_imag_in[i];
            end
        end
    end

    // Compute FFT/IFFT
    for (genvar i = 0; i < N; i++) begin
        butterfly_unit #(.DATA_W(DATA_W), .COEFF_W(COEFF_W)) butterfly_unit_inst (
            .real_in1(real_in1[i]),
            .imag_in1(imag_in1[i]),
            .real_in2(real_in2[i]),
            .imag_in2(imag_in2[i]),
            .twiddle_real(twiddle_rom_inst.twiddle_real),
            .twiddle_imag(twiddle_rom_inst.twiddle_imag),
            .real_out1(real_out1[i]),
            .imag_out1(imag_out1[i]),
            .real_out2(real_out2[i]),
            .imag_out2(imag_out2[i])
        );
    end

    // Step 6: Implement the scaling and normalization
    for (genvar i = 0; i < N; i++) begin
        assign data_real_out[i] = real_out1[i] >>> GAIN_W;
        assign data_imag_out[i] = imag_out1[i] >>> GAIN_W;
    end

    // Step 7: Implement the IFFT mode
    fsm_controller fsm_controller_inst (
        .clk(clk),
        .rst(rst),
        .start(start),
        .mode(mode),
        .stage(stage),
        .index(index),
        .done(done)
    );

    twiddle_rom #(.N(N), .COEFF_W(COEFF_W)) twiddle_rom_inst (
        .stage(stage),
        .index(index),
        .twiddle_real(twiddle_real),
        .twiddle_imag(twiddle_imag)
    );
endmodule