// Step 1: Define the module and parameters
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

// Step 2: Design the butterfly unit
module butterfly_unit #(
    parameter DATA_W = 12,
    parameter COEFF_W = 16,
    parameter GAIN_W = 4
) (
    input signed [DATA_W-1:0] a_real,
    input signed [DATA_W-1:0] a_imag,
    input signed [DATA_W-1:0] b_real,
    input signed [DATA_W-1:0] b_imag,
    input signed [COEFF_W-1:0] twiddle_real,
    input signed [COEFF_W-1:0] twiddle_imag,
    output signed [DATA_W+GAIN_W-1:0] out_real,
    output signed [DATA_W+GAIN_W-1:0] out_imag
);
    // Implement the sum/difference and complex rotation logic
    reg signed [DATA_W+GAIN_W-1:0] sum_real, sum_imag, diff_real, diff_imag;
    reg signed [DATA_W+GAIN_W-1:0] out_real_reg, out_imag_reg;
    always @(*) begin
        sum_real = a_real + b_real;
        sum_imag = a_imag + b_imag;
        diff_real = a_real - b_real;
        diff_imag = a_imag - b_imag;
        out_real_reg = sum_real * twiddle_real - sum_imag * twiddle_imag;
        out_imag_reg = sum_real * twiddle_imag + sum_imag * twiddle_real;
        out_real = out_real_reg >>> GAIN_W;
        out_imag = out_imag_reg >>> GAIN_W;
    end
endmodule

// Step 3: Design the finite-state controller
reg [3:0] state;
reg [3:0] next_state;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        state <= 0;
    end else begin
        state <= next_state;
    end
end

always @(*) begin
    case (state)
        0: begin
            if (start) begin
                next_state = 1;
            end else begin
                next_state = 0;
            end
        end
        1: begin
            next_state = 2;
        end
        2: begin
            next_state = 3;
        end
        3: begin
            next_state = 0;
        end
        default: begin
            next_state = 0;
        end
    endcase
end

// Step 4: Implement the twiddle factor ROM
reg signed [COEFF_W-1:0] twiddle_real_rom [0:N-1];
reg signed [COEFF_W-1:0] twiddle_imag_rom [0:N-1];
always @(*) begin
    twiddle_real_rom[0] = 16'd1;
    twiddle_imag_rom[0] = 16'd0;
    twiddle_real_rom[1] = 16'd0;
    twiddle_imag_rom[1] = 16'd1;
    twiddle_real_rom[2] = 16'd1;
    twiddle_imag_rom[2] = 16'd0;
    twiddle_real_rom[3] = 16'd0;
    twiddle_imag_rom[3] = 16'd1;
end

// Step 5: Implement the data processing logic
reg signed [DATA_W-1:0] data_real [0:N-1];
reg signed [DATA_W-1:0] data_imag [0:N-1];
reg signed [DATA_W+GAIN_W-1:0] data_real_out_reg [0:N-1];
reg signed [DATA_W+GAIN_W-1:0] data_imag_out_reg [0:N-1];
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        for (int i = 0; i < N; i++) begin
            data_real[i] <= data_real_in[i];
            data_imag[i] <= data_imag_in[i];
        end
    end else begin
        for (int i = 0; i < N; i++) begin
            butterfly_unit #(.DATA_W(DATA_W), .COEFF_W(COEFF_W), .GAIN_W(GAIN_W)) u_butterfly_unit (
                .a_real(data_real[i]),
                .a_imag(data_imag[i]),
                .b_real(data_real[(i + 1) % N]),
                .b_imag(data_imag[(i + 1) % N]),
                .twiddle_real(twiddle_real_rom[i]),
                .twiddle_imag(twiddle_imag_rom[i]),
                .out_real(data_real_out_reg[i]),
                .out_imag(data_imag_out_reg[i])
            );
            data_real[i] <= data_real_out_reg[i];
            data_imag[i] <= data_imag_out_reg[i];
        end
    end
end

// Step 6: Implement the control logic
reg done_reg;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        done_reg <= 0;
    end else begin
        if (state == 3) begin
            done_reg <= 1;
        end else begin
            done_reg <= 0;
        end
    end
end

// Step 7: Define the output logic
assign data_real_out = data_real;
assign data_imag_out = data_imag;
assign done = done_reg;

// Step 8: Implement the IFFT mode
reg signed [COEFF_W-1:0] twiddle_real_ifft_rom [0:N-1];
reg signed [COEFF_W-1:0] twiddle_imag_ifft_rom [0:N-1];
always @(*) begin
    twiddle_real_ifft_rom[0] = 16'd1;
    twiddle_imag_ifft_rom[0] = 16'd0;
    twiddle_real_ifft_rom[1] = 16'd0;
    twiddle_imag_ifft_rom[1] = 16'd-1;
    twiddle_real_ifft_rom[2] = 16'd1;
    twiddle_imag_ifft_rom[2] = 16'd0;
    twiddle_real_ifft_rom[3] = 16'd0;
    twiddle_imag_ifft_rom[3] = 16'd-1;
end
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        for (int i = 0; i < N; i++) begin
            if (mode) begin
                twiddle_real_rom[i] <= twiddle_real_ifft_rom[i];
                twiddle_imag_rom[i] <= twiddle_imag_ifft_rom[i];
            end else begin
                twiddle_real_rom[i] <= twiddle_real_rom[i];
                twiddle_imag_rom[i] <= twiddle_imag_rom[i];
            end
        end
    end else begin
        for (int i = 0; i < N; i++) begin
            if (mode) begin
                twiddle_real_rom[i] <= twiddle_real_ifft_rom[i];
                twiddle_imag_rom[i] <= twiddle_imag_ifft_rom[i];
            end else begin
                twiddle_real_rom[i] <= twiddle_real_rom[i];
                twiddle_imag_rom[i] <= twiddle_imag_rom[i];
            end
        end
    end
end
endmodule