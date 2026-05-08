`timescale 1ns/1ns

// Multiplier module for pipelined floating-point multiplication
module fp_multiplier #(
    parameter PIPE_DEPTH = 2
)(
    input clk,
    input [31:0] a,    // IEEE-754 floating-point input
    input [31:0] b,    // IEEE-754 floating-point input
    output reg [31:0] result
);
    // Internal pipeline registers
    reg [31:0] pipeline [0:PIPE_DEPTH-1];
    integer i;

    always @(posedge clk) begin
        // Shift pipeline and multiply
        pipeline[0] <= a * b;  // Simplified for illustration, replace with actual FP multiplication
        for (i = 1; i < PIPE_DEPTH; i = i + 1) begin
            pipeline[i] <= pipeline[i-1];
        end
        result <= pipeline[PIPE_DEPTH-1];
    end
endmodule

// Adder module for pipelined floating-point addition
module fp_adder #(
    parameter PIPE_DEPTH = 2
)(
    input clk,
    input [31:0] a,    // IEEE-754 floating-point input
    input [31:0] b,    // IEEE-754 floating-point input
    output reg [31:0] result
);
    // Internal pipeline registers
    reg [31:0] pipeline [0:PIPE_DEPTH-1];
    integer i;

    always @(posedge clk) begin
        // Shift pipeline and add
        pipeline[0] <= a + b;  // Simplified for illustration, replace with actual FP addition
        for (i = 1; i < PIPE_DEPTH; i = i + 1) begin
            pipeline[i] <= pipeline[i-1];
        end
        result <= pipeline[PIPE_DEPTH-1];
    end
endmodule

// Main FIR Filter Module
module fp_lowpass_fir_streaming #(
    parameter TAP_CNT = 31,
    parameter PIPE_DEPTH = 2
)(
    input                   clk,
    input                   rst,
    input                   valid_in,
    input   [31:0]          data_in,     // IEEE-754 float, hex
    output reg              valid_out,
    output reg [31:0]       data_out     // IEEE-754 float, hex
);

    // Declare shift register to store the most recent TAP_CNT input samples
    reg [31:0] shift_reg [0:TAP_CNT-1];
    integer j;

    // Declare coefficient memory (initialized as necessary)
    reg [31:0] coeffs_mem [0:TAP_CNT-1];

    // Declare wires and registers for multiplier outputs
    wire [31:0] mult_out [0:TAP_CNT-1];

    // Declare wires and registers for adder tree
    reg [31:0] adder_tree [0:(TAP_CNT/2)-1];

    // Step1: Shift Register Logic
    always @(posedge clk) begin
        if (rst) begin
            // Zero-extend the shift register on reset
            for (j = 0; j < TAP_CNT; j = j + 1) begin
                shift_reg[j] <= 32'h00000000;
            end
        end else if (valid_in) begin
            // Shift in new samples
            shift_reg[0] <= data_in;
            for (j = 1; j < TAP_CNT; j = j + 1) begin
                shift_reg[j] <= shift_reg[j-1];
            end
        end
    end

    // Step2: Instantiate pipelined multipliers
    genvar i;
    generate
        for (i = 0; i < TAP_CNT; i = i + 1) begin : mult_gen
            fp_multiplier #(.PIPE_DEPTH(PIPE_DEPTH)) mult (
                .clk(clk),
                .a(shift_reg[i]),
                .b(coeffs_mem[i]),
                .result(mult_out[i])
            );
        end
    endgenerate

    // Step3: Instantiate adder tree for accumulation
    always @(posedge clk) begin
        // Adder logic (simplified for illustration)
        for (i = 0; i < TAP_CNT/2; i = i + 1) begin
            adder_tree[i] <= mult_out[2*i] + mult_out[2*i+1];  // Replace with actual pipelined addition
        end

        // Final stage of accumulation
        data_out <= adder_tree[0];  // Simplified, replace with accumulation logic
    end

    // Step4: Manage valid signal
    reg [5:0] sample_count;  // Counter for initial pipeline fill

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            sample_count <= 0;
            valid_out <= 0;
        end else begin
            if (valid_in) begin
                if (sample_count < TAP_CNT - 1) begin
                    sample_count <= sample_count + 1;
                end else begin
                    valid_out <= 1;
                end
            end
        end
    end

endmodule