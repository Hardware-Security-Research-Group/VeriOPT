`timescale 1ns/1ps

// Helper module for pipelined floating-point multiplier
module fp_multiplier (
    input clk,
    input [31:0] a, // IEEE-754 float
    input [31:0] b, // IEEE-754 float
    output reg [31:0] product
);
    // Implementation of pipelined floating-point multiplier
    // Add pipeline stages according to PIPE_DEPTH if necessary
    // Using a simple combinational block for illustration
    always @(posedge clk) begin
        // Simple multiplier logic (replace with actual pipelined multiplier)
        product <= a * b;
    end
endmodule

// Helper module for pipelined floating-point adder
module fp_adder (
    input clk,
    input [31:0] a, // IEEE-754 float
    input [31:0] b, // IEEE-754 float
    output reg [31:0] sum
);
    // Implementation of pipelined floating-point adder
    // Add pipeline stages according to PIPE_DEPTH if necessary
    // Using a simple combinational block for illustration
    always @(posedge clk) begin
        // Simple adder logic (replace with actual pipelined adder)
        sum <= a + b;
    end
endmodule

// Main module for Floating-Point Low-Pass FIR Filter
module fp_lowpass_fir_streaming #(
    parameter TAP_CNT = 31,
    parameter PIPE_DEPTH = 2
) (
    input clk,
    input rst,
    input valid_in,
    input [31:0] data_in, // IEEE-754 float, hex
    output reg valid_out,
    output reg [31:0] data_out // IEEE-754 float, hex
);

    // Declare shift register to store input samples
    reg [31:0] shift_reg[TAP_CNT-1:0];
    
    // Declare coefficient memory
    reg [31:0] coeffs[TAP_CNT-1:0];
    
    // Declare product and accumulate registers
    wire [31:0] product[TAP_CNT-1:0];
    reg [31:0] accum;
    reg [31:0] accum_pipeline[TAP_CNT-1:0]; // Changed to hold intermediate accumulation results

    // Declare pipeline register for valid signal
    reg [PIPE_DEPTH-1:0] valid_pipeline;

    // Initialize coefficients (example values, replace with actual)
    initial begin
        integer i;
        for (i = 0; i < TAP_CNT; i = i + 1) begin
            coeffs[i] = 32'h3F800000; // Coefficient of 1.0 in IEEE-754
        end
    end

    // Step 2: Implement shift register logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            integer i;
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                shift_reg[i] <= 32'h0; // Zero-extension on reset
            end
        end else if (valid_in) begin
            integer i;
            for (i = TAP_CNT-1; i > 0; i = i - 1) begin
                shift_reg[i] <= shift_reg[i-1];
            end
            shift_reg[0] <= data_in;
        end
    end

    // Step 4: Multiply-Accumulate Logic
    genvar j;
    generate
        for (j = 0; j < TAP_CNT; j = j + 1) begin : MAC_LOOP
            fp_multiplier mult (
                .clk(clk),
                .a(shift_reg[j]),
                .b(coeffs[j]),
                .product(product[j])
            );
        end
    endgenerate

    // Fixed: Accumulate products without nesting always blocks
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            accum <= 32'h0;
        end else begin
            accum <= product[0]; // Start accumulation from the first product
        end
    end

    generate
        for (j = 1; j < TAP_CNT; j = j + 1) begin : ACC_LOOP
            always @(posedge clk or posedge rst) begin
                if (rst) begin
                    accum_pipeline[j] <= 32'h0;
                end else begin
                    // Accumulate each product sequentially
                    accum_pipeline[j] <= accum_pipeline[j-1] + product[j];
                end
            end
        end
    endgenerate

    // Step 6: Output Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            data_out <= 32'h0;
            valid_out <= 0;
            valid_pipeline <= 0;
        end else begin
            data_out <= accum_pipeline[TAP_CNT-1]; // Output the final accumulated result
            valid_pipeline <= {valid_pipeline[PIPE_DEPTH-2:0], valid_in};
            valid_out <= valid_pipeline[PIPE_DEPTH-1];
        end
    end

endmodule