`timescale 1ns / 1ps

// Helper module: IEEE-754 Floating Point Multiplier
module fp_multiplier (
    input  [31:0] a,
    input  [31:0] b,
    output [31:0] result
);
    // Multiplier logic goes here
    // Placeholder for actual IEEE-754 multiplier logic
    assign result = a * b; // Simplified for demonstration
endmodule

// Helper module: IEEE-754 Floating Point Adder
module fp_adder (
    input  [31:0] a,
    input  [31:0] b,
    output [31:0] result
);
    // Adder logic goes here
    // Placeholder for actual IEEE-754 adder logic
    assign result = a + b; // Simplified for demonstration
endmodule

// Main module: Floating-Point Low-Pass FIR Filter
// Fix applied: Ensure module name is consistent with design and testbench
module fp_lowpass_fir_streaming #(
    parameter TAP_CNT    = 31,
    parameter PIPE_DEPTH = 2  // Example pipeline depth
) (
    input                   clk,
    input                   rst,
    input                   valid_in,
    input   [31:0]          data_in,       // IEEE-754 float, hex
    output                  valid_out,
    output  [31:0]          data_out       // IEEE-754 float, hex
);

    // Step 2: Declare internal registers and wires
    reg [31:0] shift_reg[TAP_CNT-1:0]; // Shift register for sample storage
    reg [31:0] coeffs_mem[TAP_CNT-1:0]; // Coefficient memory
    wire [31:0] products[TAP_CNT-1:0]; // Partial products
    wire [31:0] sums[TAP_CNT-1:0]; // Partial sums

    // Pipeline registers for valid signal
    reg [PIPE_DEPTH-1:0] valid_pipeline;

    // Step 3: Initialize coefficient memory
    initial begin
        // Initialize coefficients with example values or load them dynamically
        coeffs_mem[0] = 32'h3f800000; // Example coefficient (1.0 in IEEE-754)
        // Continue initialization for all TAP_CNT coefficients
    end

    // Step 4: Shift register logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset shift register
            integer i;
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                shift_reg[i] <= 32'h00000000; // Zero-padding
            end
        end else if (valid_in) begin
            // Shift data_in into shift register
            integer i;
            for (i = TAP_CNT-1; i > 0; i = i - 1) begin
                shift_reg[i] <= shift_reg[i-1];
            end
            shift_reg[0] <= data_in;
        end
    end

    // Step 5: Multiplier pipeline
    genvar j;
    generate
        for (j = 0; j < TAP_CNT; j = j + 1) begin : mult_stage
            fp_multiplier mult (
                .a(shift_reg[j]),
                .b(coeffs_mem[j]),
                .result(products[j])
            );
        end
    endgenerate

    // Step 6: Accumulator pipeline
    generate
        for (j = 0; j < TAP_CNT; j = j + 1) begin : add_stage
            if (j == 0) begin
                assign sums[j] = products[j];
            end else begin
                fp_adder add (
                    .a(sums[j-1]),
                    .b(products[j]),
                    .result(sums[j])
                );
            end
        end
    endgenerate

    // Step 7: Valid signal handling
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_pipeline <= 0;
        end else begin
            valid_pipeline <= {valid_pipeline[PIPE_DEPTH-2:0], valid_in};
        end
    end

    assign valid_out = valid_pipeline[PIPE_DEPTH-1];

    // Step 8: Output data handling
    assign data_out = sums[TAP_CNT-1];

endmodule