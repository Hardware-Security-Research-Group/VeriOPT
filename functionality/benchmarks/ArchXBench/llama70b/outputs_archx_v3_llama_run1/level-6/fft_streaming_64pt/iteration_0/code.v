// Define the parameters and constants (Step 1)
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
    output [DATA_W+GROWTH-1:0] real_out,
    output [DATA_W+GROWTH-1:0] imag_out,
    output valid_out,
    output last_out,
    output done
);

// Calculate the number of stages (Step 1)
localparam STAGES = $clog2(POINTS);

// Define the twiddle factor ROM (Step 4)
reg [DATA_W+GROWTH-1:0] twiddle_rom[POINTS-1:0];

// Initialize the twiddle factor ROM (Step 4)
initial begin
    for (int i = 0; i < POINTS; i++) begin
        twiddle_rom[i] = {DATA_W+GROWTH{1'b0}};
    end
end

// Define the pipeline control logic (Step 2)
reg [STAGES-1:0] stage_cnt;
reg valid_out_int;
reg last_out_int;

// Implement the pipeline control logic (Step 2)
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        stage_cnt <= 'd0;
        valid_out_int <= 1'b0;
        last_out_int <= 1'b0;
    end else begin
        if (valid_in) begin
            stage_cnt <= stage_cnt + 1'd1;
            valid_out_int <= 1'b1;
            last_out_int <= last_in;
        end else begin
            stage_cnt <= 'd0;
            valid_out_int <= 1'b0;
            last_out_int <= 1'b0;
        end
    end
end

// Define the radix-2 butterfly stages (Step 3)
reg [DATA_W+GROWTH-1:0] real_out_int;
reg [DATA_W+GROWTH-1:0] imag_out_int;

// Implement the radix-2 butterfly stages (Step 3)
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        real_out_int <= 'd0;
        imag_out_int <= 'd0;
    end else begin
        // Perform the radix-2 butterfly computation
        if (valid_in) begin
            real_out_int <= real_in + (imag_in * twiddle_rom[stage_cnt]);
            imag_out_int <= imag_in - (real_in * twiddle_rom[stage_cnt]);
        end else begin
            real_out_int <= 'd0;
            imag_out_int <= 'd0;
        end
    end
end

// Assign the output signals (Step 5)
assign real_out = real_out_int;
assign imag_out = imag_out_int;
assign valid_out = valid_out_int;
assign last_out = last_out_int;
assign done = (stage_cnt == STAGES - 1);

endmodule