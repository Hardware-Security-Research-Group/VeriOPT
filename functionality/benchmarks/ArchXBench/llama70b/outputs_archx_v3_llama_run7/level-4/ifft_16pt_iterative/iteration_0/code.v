// Define the parameters
parameter N = 16;
parameter DATA_W = 12;
parameter COEFF_W = 16;
parameter GAIN_W = 4;

// Define the butterfly unit
module butterfly_unit #(
    parameter DATA_W = 12,
    parameter COEFF_W = 16,
    parameter GAIN_W = 4
) (
    input signed [DATA_W-1:0] a_real,
    input signed [DATA_W-1:0] a_imag,
    input signed [DATA_W-1:0] b_real,
    input signed [DATA_W-1:0] b_imag,
    input signed [COEFF_W-1:0] w_real,
    input signed [COEFF_W-1:0] w_imag,
    output signed [DATA_W+GAIN_W-1:0] out_real,
    output signed [DATA_W+GAIN_W-1:0] out_imag
);
    // Step 1: Define the butterfly unit
    // Implement the sum/difference and complex rotation logic within the butterfly unit
    reg signed [DATA_W+GAIN_W-1:0] sum_real, sum_imag, diff_real, diff_imag;
    always @(*) begin
        sum_real = a_real + b_real;
        sum_imag = a_imag + b_imag;
        diff_real = a_real - b_real;
        diff_imag = a_imag - b_imag;
    end
    reg signed [DATA_W+GAIN_W-1:0] out_a_real, out_a_imag, out_b_real, out_b_imag;
    always @(*) begin
        out_a_real = sum_real;
        out_a_imag = sum_imag;
        out_b_real = diff_real * w_real - diff_imag * w_imag;
        out_b_imag = diff_real * w_imag + diff_imag * w_real;
    end
    assign out_real = out_a_real;
    assign out_imag = out_a_imag;
endmodule

// Define the twiddle factor ROM
module twiddle_factor_rom #(
    parameter N = 16,
    parameter COEFF_W = 16
) (
    input [3:0] addr,
    input mode,
    output signed [COEFF_W-1:0] w_real,
    output signed [COEFF_W-1:0] w_imag
);
    // Step 3: Implement the twiddle factor ROM
    // Use the mode input to select the correct twiddle factors
    reg signed [COEFF_W-1:0] w_real_temp, w_imag_temp;
    always @(*) begin
        case (addr)
            4'd0: begin w_real_temp = 16'd16384; w_imag_temp = 16'd0; end
            4'd1: begin w_real_temp = 16'd12288; w_imag_temp = 16'd12288; end
            4'd2: begin w_real_temp = 16'd8192; w_imag_temp = 16'd16384; end
            4'd3: begin w_real_temp = 16'd0; w_imag_temp = 16'd16384; end
            4'd4: begin w_real_temp = 16'd-8192; w_imag_temp = 16'd16384; end
            4'd5: begin w_real_temp = 16'd-12288; w_imag_temp = 16'd12288; end
            4'd6: begin w_real_temp = 16'd-16384; w_imag_temp = 16'd0; end
            4'd7: begin w_real_temp = 16'd-12288; w_imag_temp = 16'd-12288; end
            default: begin w_real_temp = 16'd0; w_imag_temp = 16'd0; end
        endcase
        if (mode == 1'b1) begin
            w_real = -w_real_temp;
            w_imag = -w_imag_temp;
        end else begin
            w_real = w_real_temp;
            w_imag = w_imag_temp;
        end
    end
    assign w_real = w_real_temp;
    assign w_imag = w_imag_temp;
endmodule

// Define the fft16_iterative module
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
    // Step 4: Implement the data input and output logic
    // Define the input and output interfaces for the data_real_in and data_imag_in signals
    reg [3:0] stage;
    reg [3:0] addr;
    reg signed [DATA_W-1:0] data_real_temp [0:N-1];
    reg signed [DATA_W-1:0] data_imag_temp [0:N-1];
    always @(*) begin
        for (int i = 0; i < N; i++) begin
            data_real_temp[i] = data_real_in[i];
            data_imag_temp[i] = data_imag_in[i];
        end
    end

    // Step 5: Implement the iterative FFT/IFFT logic
    // Use the finite-state controller to iterate over log₂(N) stages
    reg signed [DATA_W+GAIN_W-1:0] data_real_out_temp [0:N-1];
    reg signed [DATA_W+GAIN_W-1:0] data_imag_out_temp [0:N-1];
    always @(posedge clk) begin
        if (rst == 1'b0) begin
            stage <= 4'd0;
            addr <= 4'd0;
            done <= 1'b0;
        end else if (start == 1'b1) begin
            if (stage < 4'd4) begin
                // Apply the butterfly unit to the input data and twiddle factors
                butterfly_unit u_butterfly_unit (
                    .a_real(data_real_temp[addr]),
                    .a_imag(data_imag_temp[addr]),
                    .b_real(data_real_temp[addr + 1]),
                    .b_imag(data_imag_temp[addr + 1]),
                    .w_real(twiddle_factor_rom.u_twiddle_factor_rom.w_real),
                    .w_imag(twiddle_factor_rom.u_twiddle_factor_rom.w_imag),
                    .out_real(data_real_out_temp[addr]),
                    .out_imag(data_imag_out_temp[addr])
                );
                twiddle_factor_rom u_twiddle_factor_rom (
                    .addr(addr),
                    .mode(mode),
                    .w_real(),
                    .w_imag()
                );
                // Store the output of each stage in a memory or register file
                data_real_temp[addr] <= data_real_out_temp[addr];
                data_imag_temp[addr] <= data_imag_out_temp[addr];
                addr <= addr + 1;
                if (addr == 4'd8) begin
                    stage <= stage + 1;
                    addr <= 4'd0;
                end
            end else begin
                done <= 1'b1;
            end
        end
    end

    // Step 6: Implement the output scaling and normalization logic
    // Implement the logic to scale the output data to avoid overflow
    // For IFFT mode, implement the output normalization logic
    always @(*) begin
        for (int i = 0; i < N; i++) begin
            data_real_out[i] = data_real_temp[i] >>> GAIN_W;
            data_imag_out[i] = data_imag_temp[i] >>> GAIN_W;
        end
    end
    assign done = done;
endmodule