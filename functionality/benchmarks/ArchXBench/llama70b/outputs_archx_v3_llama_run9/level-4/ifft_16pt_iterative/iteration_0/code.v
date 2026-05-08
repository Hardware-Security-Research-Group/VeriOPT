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
    output signed [DATA_W+1:0] out_real,
    output signed [DATA_W+1:0] out_imag
);
    // Step 1.1: Compute the sum and difference of the two inputs
    wire signed [DATA_W-1:0] sum_real = a_real + b_real;
    wire signed [DATA_W-1:0] sum_imag = a_imag + b_imag;
    wire signed [DATA_W-1:0] diff_real = a_real - b_real;
    wire signed [DATA_W-1:0] diff_imag = a_imag - b_imag;

    // Step 1.2: Apply the complex rotation using the twiddle factor
    wire signed [DATA_W+COEFF_W-1:0] prod_real = sum_real * twiddle_real - sum_imag * twiddle_imag;
    wire signed [DATA_W+COEFF_W-1:0] prod_imag = sum_real * twiddle_imag + sum_imag * twiddle_real;
    wire signed [DATA_W+COEFF_W-1:0] prod2_real = diff_real * twiddle_real + diff_imag * twiddle_imag;
    wire signed [DATA_W+COEFF_W-1:0] prod2_imag = diff_real * twiddle_imag - diff_imag * twiddle_real;

    // Step 1.3: Assign the outputs of the butterfly unit to the output signals
    assign out_real = prod_real >>> (COEFF_W - 1);
    assign out_imag = prod_imag >>> (COEFF_W - 1);
endmodule

// Step 2: Define the Finite-State Controller
module finite_state_controller #(
    parameter N = 16
) (
    input clk,
    input rst,
    input start,
    input mode, // 0: FFT, 1: IFFT
    output reg [3:0] stage,
    output reg [3:0] index
);
    // Step 2.1: Initialize the stage and index signals
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            stage <= 0;
            index <= 0;
        end else if (start) begin
            stage <= 0;
            index <= 0;
        end else if (stage < 4) begin
            // Step 2.2: Implement the logic for the finite-state controller to iterate over the log₂(N) stages
            stage <= stage + 1;
            index <= index + 1;
        end
    end
endmodule

// Step 3: Define the Twiddle Factor ROM
module twiddle_factor_rom #(
    parameter N = 16,
    parameter COEFF_W = 16
) (
    input [3:0] stage,
    input [3:0] index,
    input mode, // 0: FFT, 1: IFFT
    output reg signed [COEFF_W-1:0] twiddle_real,
    output reg signed [COEFF_W-1:0] twiddle_imag
);
    // Step 3.1: Initialize the twiddle factor signals
    always @(posedge stage or posedge index) begin
        case (stage)
            0: begin
                twiddle_real = 16'd16384; // 1.0
                twiddle_imag = 16'd0;
            end
            1: begin
                twiddle_real = 16'd16384; // 1.0
                twiddle_imag = 16'd0;
            end
            2: begin
                twiddle_real = 16'd16384; // 1.0
                twiddle_imag = 16'd0;
            end
            3: begin
                twiddle_real = 16'd16384; // 1.0
                twiddle_imag = 16'd0;
            end
            default: begin
                twiddle_real = 16'd0;
                twiddle_imag = 16'd0;
            end
        endcase
    end
    // Step 3.2: Implement the logic for the twiddle factor ROM to store the twiddle factors for the IFFT mode
    always @(posedge mode) begin
        if (mode == 1) begin
            twiddle_real = -twiddle_real;
            twiddle_imag = -twiddle_imag;
        end
    end
endmodule

// Step 4: Define the Data Input and Output
module data_io #(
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
    output signed [DATA_W+GAIN_W-1:0] data_imag_out [0:N-1]
);
    // Step 4.1: Initialize the output signals
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            for (int i = 0; i < N; i++) begin
                data_real_out[i] <= 0;
                data_imag_out[i] <= 0;
            end
        end else if (start) begin
            for (int i = 0; i < N; i++) begin
                data_real_out[i] <= data_real_in[i];
                data_imag_out[i] <= data_imag_in[i];
            end
        end
    end
    // Step 4.2: Implement the logic for the data input and output module to scale the output data to avoid overflow
    always @(posedge mode) begin
        if (mode == 1) begin
            for (int i = 0; i < N; i++) begin
                data_real_out[i] = data_real_out[i] >>> (GAIN_W - 1);
                data_imag_out[i] = data_imag_out[i] >>> (GAIN_W - 1);
            end
        end
    end
endmodule

// Step 5: Define the Iterative Control
module iterative_control #(
    parameter N = 16
) (
    input clk,
    input rst,
    input start,
    input mode, // 0: FFT, 1: IFFT
    output reg done
);
    // Step 5.1: Initialize the done signal
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            done <= 0;
        end else if (start) begin
            done <= 0;
        end else if (done == 0) begin
            // Step 5.2: Implement the logic for the iterative control module to normalize the output data for the IFFT mode
            if (mode == 1) begin
                done <= 1;
            end else begin
                done <= 0;
            end
        end
    end
endmodule

// Top-level module: fft16_iterative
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
    // Step 6: Instantiate the modules
    wire [3:0] stage;
    wire [3:0] index;
    wire signed [DATA_W-1:0] a_real;
    wire signed [DATA_W-1:0] a_imag;
    wire signed [DATA_W-1:0] b_real;
    wire signed [DATA_W-1:0] b_imag;
    wire signed [COEFF_W-1:0] twiddle_real;
    wire signed [COEFF_W-1:0] twiddle_imag;
    wire signed [DATA_W+1:0] out_real;
    wire signed [DATA_W+1:0] out_imag;

    // Step 6.1: Implement the logic for the top-level module to integrate the modules and handle the input and output data
    finite_state_controller finite_state_controller_inst (
        .clk(clk),
        .rst(rst),
        .start(start),
        .mode(mode),
        .stage(stage),
        .index(index)
    );

    twiddle_factor_rom twiddle_factor_rom_inst (
        .stage(stage),
        .index(index),
        .mode(mode),
        .twiddle_real(twiddle_real),
        .twiddle_imag(twiddle_imag)
    );

    butterfly_unit butterfly_unit_inst (
        .a_real(a_real),
        .a_imag(a_imag),
        .b_real(b_real),
        .b_imag(b_imag),
        .twiddle_real(twiddle_real),
        .twiddle_imag(twiddle_imag),
        .out_real(out_real),
        .out_imag(out_imag)
    );

    data_io data_io_inst (
        .clk(clk),
        .rst(rst),
        .start(start),
        .mode(mode),
        .data_real_in(data_real_in),
        .data_imag_in(data_imag_in),
        .data_real_out(data_real_out),
        .data_imag_out(data_imag_out)
    );

    iterative_control iterative_control_inst (
        .clk(clk),
        .rst(rst),
        .start(start),
        .mode(mode),
        .done(done)
    );

    // Step 6.2: Implement the logic for the top-level module to handle the case where the input data is not aligned with the twiddle factor
    always @(posedge mode) begin
        if (mode == 1) begin
            for (int i = 0; i < N; i++) begin
                data_real_out[i] = data_real_out[i] >>> (GAIN_W - 1);
                data_imag_out[i] = data_imag_out[i] >>> (GAIN_W - 1);
            end
        end
    end
    assign a_real = data_real_in[0];
    assign a_imag = data_imag_in[0];
    assign b_real = data_real_in[1];
    assign b_imag = data_imag_in[1];
endmodule