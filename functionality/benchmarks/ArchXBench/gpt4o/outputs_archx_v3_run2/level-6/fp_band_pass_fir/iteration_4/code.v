`timescale 1ns/1ns

// Helper module: IEEE-754 Floating-point Multiplier
module fp_multiplier (
    input  [31:0] a,
    input  [31:0] b,
    output [31:0] product
);
    // Assume this module is implemented elsewhere
    // Placeholder for the multiplier logic
    assign product = a * b; // Simplified representation
endmodule

// Helper module: IEEE-754 Floating-point Adder
module fp_adder (
    input  [31:0] a,
    input  [31:0] b,
    output [31:0] sum
);
    // Assume this module is implemented elsewhere
    // Placeholder for the adder logic
    assign sum = a + b; // Simplified representation
endmodule

module fp_bandpass_fir #(
    parameter TAP_CNT    = 63,
    parameter PIPE_DEPTH = 2
) (
    input                   clk,
    input                   rst,
    input                   valid_in,
    input       [31:0]      data_in,         // IEEE-754 float, hex
    input                   coeff_load,      // Signal to load coefficients
    input       [31:0]      coeff_data,      // Input for coefficient data
    output                  valid_out,
    output      [31:0]      data_out         // IEEE-754 float, hex
);

    // Registers and Wires
    reg [31:0] sample_shift_reg [0:TAP_CNT-1];  // Shift register for samples
    reg [31:0] coeffs_mem [0:TAP_CNT-1];        // Coefficient memory
    wire [31:0] product [0:TAP_CNT-1];          // Product of sample and coefficient
    reg [31:0] accum;                           // Accumulator for products
    reg valid_pipeline [0:TAP_CNT-1];           // Pipeline for valid signal
    reg [31:0] data_pipeline [0:TAP_CNT-1];     // Pipeline for data
    reg valid_out_reg;                          // Register for output valid
    reg [31:0] data_out_reg;                    // Register for output data
    reg [7:0] reset_counter;                    // Counter for zero-extension

    integer i;                                  // Loop iterator for non-generate block

    // Step 2: Shift Register Initialization
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                sample_shift_reg[i] <= 32'b0;
            end
        end else if (valid_in) begin
            sample_shift_reg[0] <= data_in;
            for (i = 1; i < TAP_CNT; i = i + 1) begin
                sample_shift_reg[i] <= sample_shift_reg[i-1];
            end
        end
    end

    // Step 3: Coefficient Memory Initialization
    integer coeff_index; // Fix: Use an integer to iterate over coeffs_mem
    always @(posedge clk) begin
        if (coeff_load) begin
            for (coeff_index = 0; coeff_index < TAP_CNT; coeff_index = coeff_index + 1) begin
                coeffs_mem[coeff_index] <= coeff_data; // Load coefficients into memory
            end
        end
    end

    // Step 4: Multiply-Accumulate Pipeline
    generate
        genvar j; // Declare `j` as genvar for generate block
        for (j = 0; j < TAP_CNT; j = j + 1) begin : MULT_ACCUM
            wire [31:0] prod_temp;
            fp_multiplier mult (
                .a(sample_shift_reg[j]),
                .b(coeffs_mem[j]),
                .product(prod_temp)
            );

            if (j == 0) begin
                assign product[j] = prod_temp;
            end else begin
                fp_adder add (
                    .a(product[j-1]),
                    .b(prod_temp),
                    .sum(product[j])
                );
            end
        end
    endgenerate

    // Step 5: Pipelining and Zero-Extension
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            reset_counter <= 0;
        end else if (valid_in) begin
            if (reset_counter < TAP_CNT-1) begin
                reset_counter <= reset_counter + 1;
            end
        end
    end

    // Step 6: Valid Signal and Output Data
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_out_reg <= 0;
            data_out_reg <= 32'b0;
        end else if (valid_in) begin
            if (reset_counter >= TAP_CNT-1) begin
                valid_out_reg <= 1;
                data_out_reg <= product[TAP_CNT-1];
            end else begin
                valid_out_reg <= 0;
            end
        end
    end

    assign valid_out = valid_out_reg;
    assign data_out = data_out_reg;

endmodule