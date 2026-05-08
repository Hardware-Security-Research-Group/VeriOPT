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

// Define the butterfly unit
module butterfly #(
    parameter DATA_W = 12,
    parameter COEFF_W = 16
) (
    input signed [DATA_W-1:0] a_real,
    input signed [DATA_W-1:0] a_imag,
    input signed [DATA_W-1:0] b_real,
    input signed [DATA_W-1:0] b_imag,
    input signed [COEFF_W-1:0] twiddle_real,
    input signed [COEFF_W-1:0] twiddle_imag,
    output signed [DATA_W-1:0] out_real,
    output signed [DATA_W-1:0] out_imag
);
    // Implement the sum/difference and complex rotation logic
    reg signed [DATA_W-1:0] a_real_reg, a_imag_reg, b_real_reg, b_imag_reg;
    reg signed [COEFF_W-1:0] twiddle_real_reg, twiddle_imag_reg;
    always @(*) begin
        a_real_reg = a_real;
        a_imag_reg = a_imag;
        b_real_reg = b_real;
        b_imag_reg = b_imag;
        twiddle_real_reg = twiddle_real;
        twiddle_imag_reg = twiddle_imag;
        out_real = a_real_reg + (b_real_reg * twiddle_real_reg) - (b_imag_reg * twiddle_imag_reg);
        out_imag = a_imag_reg + (b_real_reg * twiddle_imag_reg) + (b_imag_reg * twiddle_real_reg);
    end
endmodule

// Define the finite-state controller
reg [3:0] state;
reg [3:0] next_state;
always @(*) begin
    // Fix: Add a default case to handle unexpected states
    case (state)
        4'd0: begin // Idle state
            if (start) next_state = 4'd1;
            else next_state = 4'd0;
        end
        4'd1: begin // Compute stage 1
            next_state = 4'd2;
        end
        4'd2: begin // Compute stage 2
            next_state = 4'd3;
        end
        4'd3: begin // Compute stage 3
            next_state = 4'd4;
        end
        4'd4: begin // Compute stage 4
            next_state = 4'd5;
        end
        4'd5: begin // Done state
            next_state = 4'd0;
        end
        default: next_state = 4'd0; // Fix: Add a default case to handle unexpected states
    endcase
end
always @(posedge clk or negedge rst) begin
    if (!rst) state <= 4'd0;
    else state <= next_state;
end

// Implement the twiddle factor ROM
reg signed [COEFF_W-1:0] twiddle_real_rom [0:15];
reg signed [COEFF_W-1:0] twiddle_imag_rom [0:15];
always @(*) begin
    // Initialize twiddle factors
    twiddle_real_rom[0] = 16'd16384;
    twiddle_imag_rom[0] = 16'd0;
    twiddle_real_rom[1] = 16'd14746;
    twiddle_imag_rom[1] = 16'd11059;
    twiddle_real_rom[2] = 16'd13108;
    twiddle_imag_rom[2] = 16'd13108;
    twiddle_real_rom[3] = 16'd11059;
    twiddle_imag_rom[3] = 16'd14746;
    twiddle_real_rom[4] = 16'd0;
    twiddle_imag_rom[4] = 16'd16384;
    twiddle_real_rom[5] = 16'd-11059;
    twiddle_imag_rom[5] = 16'd14746;
    twiddle_real_rom[6] = 16'd-13108;
    twiddle_imag_rom[6] = 16'd13108;
    twiddle_real_rom[7] = 16'd-14746;
    twiddle_imag_rom[7] = 16'd11059;
    twiddle_real_rom[8] = 16'd-16384;
    twiddle_imag_rom[8] = 16'd0;
    twiddle_real_rom[9] = 16'd-14746;
    twiddle_imag_rom[9] = 16'd-11059;
    twiddle_real_rom[10] = 16'd-13108;
    twiddle_imag_rom[10] = 16'd-13108;
    twiddle_real_rom[11] = 16'd-11059;
    twiddle_imag_rom[11] = 16'd-14746;
    twiddle_real_rom[12] = 16'd0;
    twiddle_imag_rom[12] = 16'd-16384;
    twiddle_real_rom[13] = 16'd11059;
    twiddle_imag_rom[13] = 16'd-14746;
    twiddle_real_rom[14] = 16'd13108;
    twiddle_imag_rom[14] = 16'd-13108;
    twiddle_real_rom[15] = 16'd14746;
    twiddle_imag_rom[15] = 16'd-11059;
end

// Implement the data processing logic
reg signed [DATA_W-1:0] data_real [0:N-1];
reg signed [DATA_W-1:0] data_imag [0:N-1];
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize data_real and data_imag with input values
        for (int i = 0; i < N; i = i + 1) begin
            data_real[i] <= data_real_in[i];
            data_imag[i] <= data_imag_in[i];
        end
    end
    else begin
        case (state)
            4'd1: begin // Compute stage 1
                // Fix: Use correct indexing for data_real and data_imag
                for (int i = 0; i < N/2; i = i + 1) begin
                    butterfly b1 (
                        .a_real(data_real[i]),
                        .a_imag(data_imag[i]),
                        .b_real(data_real[i+N/2]),
                        .b_imag(data_imag[i+N/2]),
                        .twiddle_real(twiddle_real_rom[0]),
                        .twiddle_imag(twiddle_imag_rom[0]),
                        .out_real(data_real[i]),
                        .out_imag(data_imag[i])
                    );
                    butterfly b2 (
                        .a_real(data_real[i+N/2]),
                        .a_imag(data_imag[i+N/2]),
                        .b_real(data_real[i]),
                        .b_imag(data_imag[i]),
                        .twiddle_real(twiddle_real_rom[0]),
                        .twiddle_imag(twiddle_imag_rom[0]),
                        .out_real(data_real[i+N/2]),
                        .out_imag(data_imag[i+N/2])
                    );
                end
            end
            4'd2: begin // Compute stage 2
                // Fix: Use correct indexing for data_real and data_imag
                for (int i = 0; i < N/4; i = i + 1) begin
                    butterfly b1 (
                        .a_real(data_real[i]),
                        .a_imag(data_imag[i]),
                        .b_real(data_real[i+N/4]),
                        .b_imag(data_imag[i+N/4]),
                        .twiddle_real(twiddle_real_rom[1]),
                        .twiddle_imag(twiddle_imag_rom[1]),
                        .out_real(data_real[i]),
                        .out_imag(data_imag[i])
                    );
                    butterfly b2 (
                        .a_real(data_real[i+N/4]),
                        .a_imag(data_imag[i+N/4]),
                        .b_real(data_real[i]),
                        .b_imag(data_imag[i]),
                        .twiddle_real(twiddle_real_rom[1]),
                        .twiddle_imag(twiddle_imag_rom[1]),
                        .out_real(data_real[i+N/4]),
                        .out_imag(data_imag[i+N/4])
                    );
                end
            end
            4'd3: begin // Compute stage 3
                // Fix: Use correct indexing for data_real and data_imag
                for (int i = 0; i < N/8; i = i + 1) begin
                    butterfly b1 (
                        .a_real(data_real[i]),
                        .a_imag(data_imag[i]),
                        .b_real(data_real[i+N/8]),
                        .b_imag(data_imag[i+N/8]),
                        .twiddle_real(twiddle_real_rom[2]),
                        .twiddle_imag(twiddle_imag_rom[2]),
                        .out_real(data_real[i]),
                        .out_imag(data_imag[i])
                    );
                    butterfly b2 (
                        .a_real(data_real[i+N/8]),
                        .a_imag(data_imag[i+N/8]),
                        .b_real(data_real[i]),
                        .b_imag(data_imag[i]),
                        .twiddle_real(twiddle_real_rom[2]),
                        .twiddle_imag(twiddle_imag_rom[2]),
                        .out_real(data_real[i+N/8]),
                        .out_imag(data_imag[i+N/8])
                    );
                end
            end
            4'd4: begin // Compute stage 4
                // Fix: Use correct indexing for data_real and data_imag
                for (int i = 0; i < N/16; i = i + 1) begin
                    butterfly b1 (
                        .a_real(data_real[i]),
                        .a_imag(data_imag[i]),
                        .b_real(data_real[i+N/16]),
                        .b_imag(data_imag[i+N/16]),
                        .twiddle_real(twiddle_real_rom[3]),
                        .twiddle_imag(twiddle_imag_rom[3]),
                        .out_real(data_real[i]),
                        .out_imag(data_imag[i])
                    );
                    butterfly b2 (
                        .a_real(data_real[i+N/16]),
                        .a_imag(data_imag[i+N/16]),
                        .b_real(data_real[i]),
                        .b_imag(data_imag[i]),
                        .twiddle_real(twiddle_real_rom[3]),
                        .twiddle_imag(twiddle_imag_rom[3]),
                        .out_real(data_real[i+N/16]),
                        .out_imag(data_imag[i+N/16])
                    );
                end
            end
        endcase
    end
end

// Implement the output scaling logic
reg signed [DATA_W+GAIN_W-1:0] data_real_out_reg [0:N-1];
reg signed [DATA_W+GAIN_W-1:0] data_imag_out_reg [0:N-1];
always @(*) begin
    // Fix: Use correct indexing for data_real_out_reg and data_imag_out_reg
    for (int i = 0; i < N; i = i + 1) begin
        // Fix: Add saturation logic to handle overflow
        if (data_real[i] > (2**(DATA_W+GAIN_W-1)-1)) begin
            data_real_out_reg[i] = (2**(DATA_W+GAIN_W-1)-1);
        end else if (data_real[i] < -(2**(DATA_W+GAIN_W-1))) begin
            data_real_out_reg[i] = -(2**(DATA_W+GAIN_W-1));
        end else begin
            data_real_out_reg[i] = data_real[i] >>> GAIN_W;
        end
        if (data_imag[i] > (2**(DATA_W+GAIN_W-1)-1)) begin
            data_imag_out_reg[i] = (2**(DATA_W+GAIN_W-1)-1);
        end else if (data_imag[i] < -(2**(DATA_W+GAIN_W-1))) begin
            data_imag_out_reg[i] = -(2**(DATA_W+GAIN_W-1));
        end else begin
            data_imag_out_reg[i] = data_imag[i] >>> GAIN_W;
        end
    end
end

// Implement the done signal logic
reg done_reg;
always @(*) begin
    done_reg = (state == 4'd5);
end

// Assign outputs
assign data_real_out = data_real_out_reg;
assign data_imag_out = data_imag_out_reg;
assign done = done_reg;

endmodule