`timescale 1ns/1ps

// Helper Module: Pipelined Floating-Point Multiplier
module fp_multiplier (
    input wire clk,
    input wire rst,
    input wire valid_in,
    input wire [31:0] a,
    input wire [31:0] b,
    output reg valid_out,
    output reg [31:0] result
);
    // Multiplier logic with pipelining
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            result <= 32'b0;
            valid_out <= 1'b0;
        end else if (valid_in) begin
            result <= a * b; // Simplified multiplication for illustration
            valid_out <= 1'b1;
        end else begin
            valid_out <= 1'b0;
        end
    end
endmodule

// Helper Module: Pipelined Floating-Point Adder
module fp_adder (
    input wire clk,
    input wire rst,
    input wire valid_in,
    input wire [31:0] a,
    input wire [31:0] b,
    output reg valid_out,
    output reg [31:0] sum
);
    // Adder logic with pipelining
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            sum <= 32'b0;
            valid_out <= 1'b0;
        end else if (valid_in) begin
            sum <= a + b; // Simplified addition for illustration
            valid_out <= 1'b1;
        end else begin
            valid_out <= 1'b0;
        end
    end
endmodule

// Main Module: Floating-Point High-Pass FIR Filter
module fp_highpass_fir #(
    parameter TAP_CNT = 31,
    parameter PIPE_DEPTH = 2
) (
    input wire clk,
    input wire rst,
    input wire valid_in,
    input wire [31:0] data_in,
    output reg valid_out,
    output reg [31:0] data_out,
    input wire [31:0] coeff_in,     // New input for coefficient loading
    input wire [5:0] coeff_index,   // Index for loading coefficients
    input wire coeff_wr_en          // Enable signal for coefficient writing
);
    
    // Declare and initialize delay line for input samples
    reg [31:0] delay_line [0:TAP_CNT-1];
    integer i;
    
    // Declare storage for filter coefficients
    reg [31:0] coeffs_mem [0:TAP_CNT-1];
    
    // Multiplication and addition product arrays
    wire [31:0] product [0:TAP_CNT-1];
    wire product_valid [0:TAP_CNT-1];
    
    // Instantiate pipelined multipliers
    genvar j;
    generate
        for (j = 0; j < TAP_CNT; j = j + 1) begin : multiplier_gen
            fp_multiplier mult (
                .clk(clk),
                .rst(rst),
                .valid_in(valid_in),
                .a(delay_line[j]),
                .b(coeffs_mem[j]),
                .valid_out(product_valid[j]),
                .result(product[j])
            );
        end
    endgenerate
    
    // Implement a comprehensive pipelined adder tree
    wire [31:0] adder_level1[0:(TAP_CNT/2)-1];
    wire [31:0] adder_level2[0:(TAP_CNT/4)-1];
    wire [31:0] adder_tree_result;
    wire adder_tree_valid;

    // First level of the adder tree
    generate
        for (j = 0; j < TAP_CNT/2; j = j + 1) begin : adder_level1_gen
            fp_adder adder (
                .clk(clk),
                .rst(rst),
                .valid_in(product_valid[2*j] & product_valid[2*j+1]),
                .a(product[2*j]),
                .b(product[2*j+1]),
                .valid_out(adder_tree_valid),
                .sum(adder_level1[j])
            );
        end
    endgenerate

    // Second level of the adder tree
    generate
        for (j = 0; j < TAP_CNT/4; j = j + 1) begin : adder_level2_gen
            fp_adder adder (
                .clk(clk),
                .rst(rst),
                .valid_in(adder_tree_valid),
                .a(adder_level1[2*j]),
                .b(adder_level1[2*j+1]),
                .valid_out(adder_tree_valid),
                .sum(adder_level2[j])
            );
        end
    endgenerate

    // Final reduction of the adder tree
    fp_adder final_adder (
        .clk(clk),
        .rst(rst),
        .valid_in(adder_tree_valid),
        .a(adder_level2[0]),
        .b(adder_level2[1]),
        .valid_out(adder_tree_valid),
        .sum(adder_tree_result)
    );

    // Valid signal pipeline
    reg [PIPE_DEPTH-1:0] valid_pipeline;
    
    // Handling valid_out and data_out
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_pipeline <= 0;
            valid_out <= 0;
            data_out <= 32'b0;
        end else begin
            valid_pipeline <= {valid_pipeline[PIPE_DEPTH-2:0], adder_tree_valid};
            valid_out <= valid_pipeline[PIPE_DEPTH-1];
            if (valid_pipeline[PIPE_DEPTH-1]) begin
                data_out <= adder_tree_result; // Output the final sum when valid
            end
        end
    end
    
    // Update delay line with new samples
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                delay_line[i] <= 32'b0; // Initialize delay line to zero
            end
        end else if (valid_in) begin
            for (i = TAP_CNT-1; i > 0; i = i - 1) begin
                delay_line[i] <= delay_line[i-1]; // Shift samples
            end
            delay_line[0] <= data_in; // New sample input
        end
    end

    // Logic to load coefficients into memory using the provided interface
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                coeffs_mem[i] <= 32'h0; // Initialize coefficients to zero
            end
        end else if (coeff_wr_en) begin
            coeffs_mem[coeff_index] <= coeff_in; // Load coefficient
        end
    end

endmodule