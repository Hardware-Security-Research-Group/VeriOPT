`timescale 1ns/1ns

// Helper module for ROM to store twiddle factors
module twiddle_rom #(parameter STAGES = 6, parameter DATA_W = 16)(
    input [STAGES-1:0] addr,
    output reg [DATA_W-1:0] twiddle_real,
    output reg [DATA_W-1:0] twiddle_imag
);
    // Initialize ROM values for twiddle factors
    // Note: For simplicity, this is a placeholder. Actual twiddle factors need to be calculated and stored.
    always @(*) begin
        case(addr)
            // Example values; replace with actual twiddle factors
            0: begin twiddle_real = 16'h4000; twiddle_imag = 16'h0000; end // 1 + 0i
            1: begin twiddle_real = 16'h2D41; twiddle_imag = 16'hB504; end // cos(pi/4) + sin(pi/4)i
            // Add more cases for other twiddle factors
            default: begin twiddle_real = 16'h0000; twiddle_imag = 16'h0000; end
        endcase
    end
endmodule

// Main FFT module
module fft64_streaming #(
    parameter DATA_W = 16,
    parameter POINTS = 64,
    parameter GROWTH = 4
) (
    input clk,
    input rst,
    input [DATA_W-1:0] real_in,
    input [DATA_W-1:0] imag_in,
    input valid_in,
    input last_in,
    output reg [DATA_W+GROWTH-1:0] real_out,
    output reg [DATA_W+GROWTH-1:0] imag_out,
    output reg valid_out,
    output reg last_out,
    output reg done
);

    // Local Parameters
    localparam STAGES = $clog2(POINTS);

    // Internal registers and wires
    reg [DATA_W+GROWTH-1:0] real_buffer [0:POINTS-1];
    reg [DATA_W+GROWTH-1:0] imag_buffer [0:POINTS-1];
    reg [DATA_W+GROWTH-1:0] real_temp, imag_temp;

    reg [STAGES-1:0] stage_counter;
    reg [DATA_W-1:0] twiddle_real, twiddle_imag;

    wire [DATA_W-1:0] twiddle_real_wire, twiddle_imag_wire;

    // Instantiate the twiddle factor ROM
    twiddle_rom #(.STAGES(STAGES), .DATA_W(DATA_W)) twiddle_rom_inst (
        .addr(stage_counter),
        .twiddle_real(twiddle_real_wire),
        .twiddle_imag(twiddle_imag_wire)
    );

    // Step 3: Input Buffering
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Initialize buffers and control signals
            integer i;
            for (i = 0; i < POINTS; i = i + 1) begin
                real_buffer[i] <= 0;
                imag_buffer[i] <= 0;
            end
            stage_counter <= 0;
        end else if (valid_in) begin
            // Load input into buffer
            real_buffer[stage_counter] <= {{GROWTH{real_in[DATA_W-1]}}, real_in};
            imag_buffer[stage_counter] <= {{GROWTH{imag_in[DATA_W-1]}}, imag_in};
            stage_counter <= stage_counter + 1;
        end
    end

    // Step 4: Butterfly Computation for Each Stage
    always @(posedge clk) begin
        integer j;
        if (!rst && stage_counter == POINTS) begin
            for (j = 0; j < POINTS/2; j = j + 1) begin
                // Retrieve the current twiddle factors
                twiddle_real <= twiddle_real_wire;
                twiddle_imag <= twiddle_imag_wire;

                // Compute butterfly output
                real_temp <= real_buffer[j] - (twiddle_real * imag_buffer[j] + twiddle_imag * real_buffer[j]);
                imag_temp <= imag_buffer[j] + (twiddle_real * imag_buffer[j] - twiddle_imag * real_buffer[j]);

                // Store results
                real_buffer[j] <= real_temp;
                imag_buffer[j] <= imag_temp;
            end
        end
    end

    // Step 5: Pipeline Control Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_out <= 0;
            last_out <= 0;
            done <= 0;
        end else begin
            // Control pipeline valid/last signals
            valid_out <= valid_in;
            last_out <= last_in;
            done <= (stage_counter == POINTS && valid_in);
        end
    end

    // Step 6: Output Logic
    always @(posedge clk) begin
        if (!rst && done) begin
            real_out <= real_buffer[stage_counter];
            imag_out <= imag_buffer[stage_counter];
        end
    end

endmodule