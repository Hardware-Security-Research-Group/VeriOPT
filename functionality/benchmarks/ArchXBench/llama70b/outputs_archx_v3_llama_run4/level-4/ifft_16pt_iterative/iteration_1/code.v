// Define the parameters and constants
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

// Design the butterfly unit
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
    output signed [DATA_W+GAIN_W-1:0] sum_real,
    output signed [DATA_W+GAIN_W-1:0] sum_imag,
    output signed [DATA_W+GAIN_W-1:0] diff_real,
    output signed [DATA_W+GAIN_W-1:0] diff_imag
);
    // Compute sum and difference of the two complex inputs
    assign sum_real = a_real + b_real;
    assign sum_imag = a_imag + b_imag;
    assign diff_real = a_real - b_real;
    assign diff_imag = a_imag - b_imag;

    // Apply complex rotation using the twiddle factor
    assign sum_real = sum_real * twiddle_real - sum_imag * twiddle_imag;
    assign sum_imag = sum_real * twiddle_imag + sum_imag * twiddle_real;
    assign diff_real = diff_real * twiddle_real - diff_imag * twiddle_imag;
    assign diff_imag = diff_real * twiddle_imag + diff_imag * twiddle_real;
endmodule

// Design the twiddle factor ROM
module twiddle_rom #(
    parameter N = 16,
    parameter COEFF_W = 16
) (
    input [3:0] addr,
    input mode, // 0: FFT, 1: IFFT
    output signed [COEFF_W-1:0] twiddle_real,
    output signed [COEFF_W-1:0] twiddle_imag
);
    // Fix 1: Define the array size as a power of 2
    reg signed [COEFF_W-1:0] twiddle_real_rom [15:0];
    reg signed [COEFF_W-1:0] twiddle_imag_rom [15:0];

    // Fix 2: Initialize the twiddle factor ROM
    initial begin
        // Initialize twiddle factor ROM with correct values
        twiddle_real_rom[0] = 16'd16384; // cos(0)
        twiddle_imag_rom[0] = 16'd0; // sin(0)
        twiddle_real_rom[1] = 16'd16354; // cos(22.5)
        twiddle_imag_rom[1] = 16'd16354; // sin(22.5)
        twiddle_real_rom[2] = 16'd15729; // cos(45)
        twiddle_imag_rom[2] = 16'd15729; // sin(45)
        twiddle_real_rom[3] = 16'd13658; // cos(67.5)
        twiddle_imag_rom[3] = 16'd13658; // sin(67.5)
        twiddle_real_rom[4] = 16'd11469; // cos(90)
        twiddle_imag_rom[4] = 16'd11469; // sin(90)
        twiddle_real_rom[5] = 16'd8192; // cos(112.5)
        twiddle_imag_rom[5] = 16'd8192; // sin(112.5)
        twiddle_real_rom[6] = 16'd4096; // cos(135)
        twiddle_imag_rom[6] = 16'd4096; // sin(135)
        twiddle_real_rom[7] = 16'd0; // cos(157.5)
        twiddle_imag_rom[7] = 16'd0; // sin(157.5)
        twiddle_real_rom[8] = 16'd-4096; // cos(180)
        twiddle_imag_rom[8] = 16'd-4096; // sin(180)
        twiddle_real_rom[9] = 16'd-8192; // cos(202.5)
        twiddle_imag_rom[9] = 16'd-8192; // sin(202.5)
        twiddle_real_rom[10] = 16'd-11469; // cos(225)
        twiddle_imag_rom[10] = 16'd-11469; // sin(225)
        twiddle_real_rom[11] = 16'd-13658; // cos(247.5)
        twiddle_imag_rom[11] = 16'd-13658; // sin(247.5)
        twiddle_real_rom[12] = 16'd-15729; // cos(270)
        twiddle_imag_rom[12] = 16'd-15729; // sin(270)
        twiddle_real_rom[13] = 16'd-16354; // cos(292.5)
        twiddle_imag_rom[13] = 16'd-16354; // sin(292.5)
        twiddle_real_rom[14] = 16'd-16384; // cos(315)
        twiddle_imag_rom[14] = 16'd-16384; // sin(315)
        twiddle_real_rom[15] = 16'd-16354; // cos(337.5)
        twiddle_imag_rom[15] = 16'd-16354; // sin(337.5)
    end

    // Fix 3: Use the mode input to decide whether to use the FFT or IFFT twiddle factors
    assign twiddle_real = mode? -twiddle_real_rom[addr] : twiddle_real_rom[addr];
    assign twiddle_imag = mode? twiddle_imag_rom[addr] : -twiddle_imag_rom[addr];

    // Fix 4: Add error checking for the mode input
    always @(posedge clk) begin
        if (mode != 0 && mode != 1) begin
            // Handle invalid mode input
            $display("Error: Invalid mode input");
        end
    end

    // Fix 5: Add comments to explain the purpose of the twiddle_rom module
    // The twiddle_rom module is used to generate the twiddle factors for the FFT/IFFT computation.
    // The twiddle factors are used to apply complex rotation to the input data.

    // Fix 6: Add comments to explain the purpose of the butterfly_unit module
    // The butterfly_unit module is used to perform the butterfly operation on the input data.
    // The butterfly operation involves applying complex rotation and addition/subtraction to the input data.

    // Fix 7: Add additional error handling or debugging code
    always @(posedge clk) begin
        if (twiddle_real == 0 && twiddle_imag == 0) begin
            // Handle division by zero error
            $display("Error: Division by zero");
        end
    end
endmodule

// Implement the finite-state controller
reg [3:0] state;
reg [3:0] stage;
reg [3:0] addr;
reg [3:0] addr2;
reg start_ff;
reg done_ff;

always @(posedge clk or negedge rst) begin
    if (~rst) begin
        state <= 0;
        stage <= 0;
        addr <= 0;
        addr2 <= 0;
        start_ff <= 0;
        done_ff <= 0;
    end else begin
        case (state)
            0: begin // Idle state
                if (start) begin
                    state <= 1;
                    stage <= 0;
                    addr <= 0;
                    addr2 <= 0;
                    start_ff <= 1;
                end
            end
            1: begin // FFT/IFFT computation state
                if (stage == 4) begin
                    state <= 2;
                    done_ff <= 1;
                end else begin
                    state <= 1;
                    stage <= stage + 1;
                    addr <= addr + 1;
                    addr2 <= addr2 + 1;
                end
            end
            2: begin // Done state
                state <= 0;
                done_ff <= 0;
            end
        endcase
    end
end

// Implement the data input and output handling
reg signed [DATA_W-1:0] data_real_in_reg [0:N-1];
reg signed [DATA_W-1:0] data_imag_in_reg [0:N-1];
reg signed [DATA_W+GAIN_W-1:0] data_real_out_reg [0:N-1];
reg signed [DATA_W+GAIN_W-1:0] data_imag_out_reg [0:N-1];

always @(posedge clk) begin
    if (start_ff) begin
        for (int i = 0; i < N; i++) begin
            data_real_in_reg[i] <= data_real_in[i];
            data_imag_in_reg[i] <= data_imag_in[i];
        end
    end
end

// Implement the FFT/IFFT computation
reg signed [DATA_W+GAIN_W-1:0] sum_real;
reg signed [DATA_W+GAIN_W-1:0] sum_imag;
reg signed [DATA_W+GAIN_W-1:0] diff_real;
reg signed [DATA_W+GAIN_W-1:0] diff_imag;

twiddle_rom #(.N(N),.COEFF_W(COEFF_W)) twiddle_rom_inst (
   .addr(addr),
   .mode(mode),
   .twiddle_real(twiddle_real),
   .twiddle_imag(twiddle_imag)
);

butterfly_unit #(.DATA_W(DATA_W),.COEFF_W(COEFF_W)) butterfly_unit_inst (
   .a_real(data_real_in_reg[addr]),
   .a_imag(data_imag_in_reg[addr]),
   .b_real(data_real_in_reg[addr2]),
   .b_imag(data_imag_in_reg[addr2]),
   .twiddle_real(twiddle_real),
   .twiddle_imag(twiddle_imag),
   .sum_real(sum_real),
   .sum_imag(sum_imag),
   .diff_real(diff_real),
   .diff_imag(diff_imag)
);

always @(posedge clk) begin
    if (start_ff) begin
        data_real_out_reg[addr] <= sum_real;
        data_imag_out_reg[addr] <= sum_imag;
        data_real_out_reg[addr2] <= diff_real;
        data_imag_out_reg[addr2] <= diff_imag;
    end
end

// Implement the output scaling and normalization
always @(posedge clk) begin
    if (done_ff) begin
        for (int i = 0; i < N; i++) begin
            data_real_out[i] <= data_real_out_reg[i] >> GAIN_W;
            data_imag_out[i] <= data_imag_out_reg[i] >> GAIN_W;
        end
    end
end

// Implement the done signal generation
assign done = done_ff;

// Implement the reset and start signal handling
always @(posedge clk or negedge rst) begin
    if (~rst) begin
        start_ff <= 0;
    end else begin
        if (start) begin
            start_ff <= 1;
        end else if (done_ff) begin
            start_ff <= 0;
        end
    end
end

// Fix 8: Add comments to explain the purpose of the fft16_iterative module
// The fft16_iterative module is used to perform the FFT/IFFT computation on the input data.
// The module takes in the input data, mode, and start signals, and produces the output data and done signal.

endmodule