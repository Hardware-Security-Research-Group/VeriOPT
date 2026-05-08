`timescale 1ns/1ps

// Helper module for pipelined IEEE-754 floating-point multiplier
module fp_multiplier (
    input wire clk,
    input wire [31:0] a,
    input wire [31:0] b,
    output reg [31:0] y
);
    // Implement pipelined floating-point multiplication
    // For simplicity, assume a 2-stage pipeline here
    reg [31:0] stage1_a, stage1_b, stage2_result;

    always @(posedge clk) begin
        // Stage 1: Latch inputs
        stage1_a <= a;
        stage1_b <= b;
        // Stage 2: Compute result
        stage2_result <= stage1_a * stage1_b; // Replace with actual IEEE-754 multiplication
        y <= stage2_result;
    end
endmodule

// Helper module for pipelined IEEE-754 floating-point adder
module fp_adder (
    input wire clk,
    input wire [31:0] a,
    input wire [31:0] b,
    output reg [31:0] y
);
    // Implement pipelined floating-point addition
    // For simplicity, assume a 2-stage pipeline here
    reg [31:0] stage1_a, stage1_b, stage2_result;

    always @(posedge clk) begin
        // Stage 1: Latch inputs
        stage1_a <= a;
        stage1_b <= b;
        // Stage 2: Compute result
        stage2_result <= stage1_a + stage1_b; // Replace with actual IEEE-754 addition
        y <= stage2_result;
    end
endmodule

// Main module for the fp_bandpass_fir
module fp_bandpass_fir #(
    parameter TAP_CNT = 63,
    parameter PIPE_DEPTH = 2
) (
    input wire clk,
    input wire rst,
    input wire valid_in,
    input wire [31:0] data_in,
    output reg valid_out,
    output reg [31:0] data_out
);

    // Declare registers and memory for samples and coefficients
    reg [31:0] shift_reg [0:TAP_CNT-1];
    reg [31:0] coeffs_mem [0:TAP_CNT-1];
    reg [31:0] product_pipeline [0:TAP_CNT-1];
    reg [31:0] sum_pipeline [0:TAP_CNT-1]; // Adjusted size for intermediate sums
    reg valid_pipeline [0:PIPE_DEPTH-1];

    integer i;

    // Step 3: Shift register for input samples
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                shift_reg[i] <= 32'b0;
            end
        end else if (valid_in) begin
            // Shift samples
            for (i = TAP_CNT-1; i > 0; i = i - 1) begin
                shift_reg[i] <= shift_reg[i-1];
            end
            shift_reg[0] <= data_in;
        end
    end

    // Step 4: Coefficient storage (Assume preloaded for this example)
    initial begin
        // Initialize coefficients (Example: user-defined values)
        for (i = 0; i < TAP_CNT; i = i + 1) begin
            coeffs_mem[i] = 32'h3F800000; // Example coefficient value (1.0 in IEEE-754)
        end
    end

    // Step 5: Pipelined Multiply-Accumulate Operations
    generate
        genvar j;
        for (j = 0; j < TAP_CNT; j = j + 1) begin : mult_stage
            fp_multiplier mult_inst (
                .clk(clk),
                .a(shift_reg[j]),
                .b(coeffs_mem[j]),
                .y(product_pipeline[j])
            );
        end
    endgenerate

    // Fix: Properly handle accumulation using a separate always block
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Initialize sum_pipeline and valid_pipeline on reset
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                sum_pipeline[i] <= 32'b0;
            end
            for (i = 0; i < PIPE_DEPTH; i = i + 1) begin
                valid_pipeline[i] <= 1'b0;
            end
        end else begin
            // Initialize accumulation with the first product
            sum_pipeline[0] <= product_pipeline[0];
            
            // Accumulate remaining products using adders
            for (i = 1; i < TAP_CNT; i = i + 1) begin
                // Ensure each adder instance has a unique name and manage output correctly
                fp_adder add_inst (
                    .clk(clk),
                    .a(sum_pipeline[i-1]),
                    .b(product_pipeline[i]),
                    .y(sum_pipeline[i])
                );
            end
            
            // Final accumulated result
            data_out <= sum_pipeline[TAP_CNT-1];

            // Manage valid signal through the pipeline
            valid_pipeline[0] <= valid_in;
            for (i = 1; i < PIPE_DEPTH; i = i + 1) begin
                valid_pipeline[i] <= valid_pipeline[i-1];
            end
        end
    end

    // Step 8: Valid Output Generation
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_out <= 1'b0;
        end else begin
            valid_out <= valid_pipeline[PIPE_DEPTH-1];
        end
    end

endmodule