// Step 1: Define the Parameters and Module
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

// Step 2: Design the Butterfly Unit
module butterfly_unit #(
    parameter DATA_W = 12,
    parameter COEFF_W = 16
) (
    input signed [DATA_W-1:0] data_real_in1,
    input signed [DATA_W-1:0] data_imag_in1,
    input signed [DATA_W-1:0] data_real_in2,
    input signed [DATA_W-1:0] data_imag_in2,
    input signed [COEFF_W-1:0] twiddle_real,
    input signed [COEFF_W-1:0] twiddle_imag,
    output signed [DATA_W-1:0] data_real_out1,
    output signed [DATA_W-1:0] data_imag_out1,
    output signed [DATA_W-1:0] data_real_out2,
    output signed [DATA_W-1:0] data_imag_out2
);
    // Compute sum and difference of inputs
    reg signed [DATA_W-1:0] sum_real, diff_real;
    reg signed [DATA_W-1:0] sum_imag, diff_imag;

    always @(posedge clk) begin
        sum_real <= data_real_in1 + data_real_in2;
        diff_real <= data_real_in1 - data_real_in2;
        sum_imag <= data_imag_in1 + data_imag_in2;
        diff_imag <= data_imag_in1 - data_imag_in2;
    end

    // Apply complex rotation using twiddle factor
    reg signed [DATA_W-1:0] rotated_real1, rotated_imag1;
    reg signed [DATA_W-1:0] rotated_real2, rotated_imag2;

    always @(posedge clk) begin
        rotated_real1 <= sum_real * twiddle_real - sum_imag * twiddle_imag;
        rotated_imag1 <= sum_real * twiddle_imag + sum_imag * twiddle_real;
        rotated_real2 <= diff_real * twiddle_real + diff_imag * twiddle_imag;
        rotated_imag2 <= -diff_real * twiddle_imag + diff_imag * twiddle_real;
    end

    // Assign outputs
    assign data_real_out1 = rotated_real1;
    assign data_imag_out1 = rotated_imag1;
    assign data_real_out2 = rotated_real2;
    assign data_imag_out2 = rotated_imag2;
endmodule

// Step 3: Design the Finite-State Controller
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
                next_state <= 1;
            end else begin
                next_state <= 0;
            end
        end
        1: begin
            if (mode) begin
                next_state <= 2;
            end else begin
                next_state <= 3;
            end
        end
        2: begin
            next_state <= 4;
        end
        3: begin
            next_state <= 4;
        end
        4: begin
            if (done) begin
                next_state <= 0;
            end else begin
                next_state <= 4;
            end
        end
    endcase
end

// Step 4: Implement the Twiddle Factor ROM
reg signed [COEFF_W-1:0] twiddle_real, twiddle_imag;

always @(posedge clk) begin
    case (state)
        1: begin
            twiddle_real <= 1;
            twiddle_imag <= 0;
        end
        2: begin
            twiddle_real <= -1;
            twiddle_imag <= 0;
        end
        3: begin
            twiddle_real <= 1;
            twiddle_imag <= 0;
        end
        4: begin
            twiddle_real <= 0;
            twiddle_imag <= 1;
        end
    endcase
end

// Step 5: Implement the Data Input/Output Logic
reg signed [DATA_W-1:0] data_real_in_temp [0:N-1];
reg signed [DATA_W-1:0] data_imag_in_temp [0:N-1];

always @(posedge clk) begin
    for (int i = 0; i < N; i++) begin
        data_real_in_temp[i] <= data_real_in[i];
        data_imag_in_temp[i] <= data_imag_in[i];
    end
end

// Step 6: Implement the Iterative Control Logic
reg start_iter;
reg done_iter;

always @(posedge clk) begin
    if (start) begin
        start_iter <= 1;
    end else begin
        start_iter <= 0;
    end
end

always @(posedge clk) begin
    if (done_iter) begin
        done <= 1;
    end else begin
        done <= 0;
    end
end

// Step 7: Implement the Done Signal Logic
reg done_temp;

always @(posedge clk) begin
    if (state == 4) begin
        done_temp <= 1;
    end else begin
        done_temp <= 0;
    end
end

assign done = done_temp;

// Step 8: Test and Verify the Design (Not implemented here)

endmodule