`timescale 1ns/1ns

// Helper module for the butterfly computation
module butterfly_unit #(
    parameter DATA_W = 12,
    parameter COEFF_W = 16
)(
    input signed [DATA_W-1:0] a_real,
    input signed [DATA_W-1:0] a_imag,
    input signed [DATA_W-1:0] b_real,
    input signed [DATA_W-1:0] b_imag,
    input signed [COEFF_W-1:0] twiddle_real,
    input signed [COEFF_W-1:0] twiddle_imag,
    output signed [DATA_W:0] sum_real,
    output signed [DATA_W:0] sum_imag,
    output signed [DATA_W:0] diff_real,
    output signed [DATA_W:0] diff_imag
);
    wire signed [DATA_W+COEFF_W-1:0] prod1_real, prod2_imag, prod3_real, prod4_imag;

    // Multiply b with twiddle factor
    assign prod1_real = b_real * twiddle_real;
    assign prod2_imag = b_imag * twiddle_imag;
    assign prod3_real = b_imag * twiddle_real;
    assign prod4_imag = b_real * twiddle_imag;

    // Compute the sum and difference
    assign sum_real = a_real + (prod1_real - prod2_imag) >>> (COEFF_W - DATA_W);
    assign sum_imag = a_imag + (prod3_real + prod4_imag) >>> (COEFF_W - DATA_W);
    assign diff_real = a_real - (prod1_real - prod2_imag) >>> (COEFF_W - DATA_W);
    assign diff_imag = a_imag - (prod3_real + prod4_imag) >>> (COEFF_W - DATA_W);
endmodule

// Main IFFT module (Fix: Changed module name from fft16_iterative to ifft16_iterative)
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
    output wire done  // Ensure correct binding and continuous drive
);

    // Parameters for FSM states
    localparam IDLE = 2'b00, LOAD = 2'b01, COMPUTE = 2'b10, UNLOAD = 2'b11;
    
    reg [1:0] state; // FSM state
    reg [3:0] stage; // Current stage
    reg [3:0] pair_idx; // Current pair index
    reg signed [DATA_W-1:0] real_buffer [0:N-1];
    reg signed [DATA_W-1:0] imag_buffer [0:N-1];

    // Twiddle factor ROM
    reg signed [COEFF_W-1:0] twiddle_real_rom [0:N/2-1];
    reg signed [COEFF_W-1:0] twiddle_imag_rom [0:N/2-1];

    // Fix: Initializing twiddle factors (example values; these need to be computed)
    initial begin
        // Populate twiddle ROM with actual values
        twiddle_real_rom[0] = 16'd32767; // cos(0)
        twiddle_imag_rom[0] = 16'd0;     // sin(0)
        // Additional twiddle values...
    end

    // Calculate twiddle factor index
    wire [3:0] twiddle_factor_idx;
    assign twiddle_factor_idx = pair_idx << stage;

    // Butterfly unit instantiation
    wire signed [DATA_W:0] sum_real, sum_imag, diff_real, diff_imag;
    butterfly_unit #(.DATA_W(DATA_W), .COEFF_W(COEFF_W)) u_butterfly (
        .a_real(real_buffer[pair_idx]),
        .a_imag(imag_buffer[pair_idx]),
        .b_real(real_buffer[pair_idx + N/2]),
        .b_imag(imag_buffer[pair_idx + N/2]),
        .twiddle_real(twiddle_real_rom[twiddle_factor_idx]),
        .twiddle_imag((mode) ? -twiddle_imag_rom[twiddle_factor_idx] : twiddle_imag_rom[twiddle_factor_idx]),
        .sum_real(sum_real),
        .sum_imag(sum_imag),
        .diff_real(diff_real),
        .diff_imag(diff_imag)
    );

    // Internal signal for done logic
    reg done_reg;
    assign done = done_reg;  // Fix: Drive the output wire with an internal reg

    // FSM for iterative control
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
            done_reg <= 1'b0;  // Fix: Reset done_reg on reset
        end else begin
            case (state)
                IDLE: begin
                    if (start) begin
                        state <= LOAD;
                        done_reg <= 1'b0; // Fix: Clear done_reg when starting
                        stage <= 0;
                        pair_idx <= 0;
                    end
                end

                LOAD: begin
                    // Load input data into buffers
                    for (int i = 0; i < N; i = i + 1) begin
                        real_buffer[i] <= data_real_in[i];
                        imag_buffer[i] <= data_imag_in[i];
                    end
                    state <= COMPUTE;
                end

                COMPUTE: begin
                    // Perform butterfly computation
                    real_buffer[pair_idx] <= sum_real;
                    imag_buffer[pair_idx] <= sum_imag;
                    real_buffer[pair_idx + N/2] <= diff_real;
                    imag_buffer[pair_idx + N/2] <= diff_imag;

                    // Move to next pair
                    pair_idx <= pair_idx + 1;
                    if (pair_idx == (N/2)-1) begin
                        pair_idx <= 0;
                        stage <= stage + 1;
                        if (stage == 3) // log2(16) - 1
                            state <= UNLOAD;
                    end
                end

                UNLOAD: begin
                    // Output results and set done_reg
                    for (int i = 0; i < N; i = i + 1) begin
                        data_real_out[i] <= real_buffer[i] >>> GAIN_W;
                        data_imag_out[i] <= imag_buffer[i] >>> GAIN_W;
                    end
                    done_reg <= 1'b1;  // Fix: Assert done_reg in UNLOAD state
                    state <= DONE;
                end

                DONE: begin
                    // Fix: Keep done_reg high until reset or new start
                    if (!start) state <= IDLE;
                end
            endcase
        end
    end

endmodule