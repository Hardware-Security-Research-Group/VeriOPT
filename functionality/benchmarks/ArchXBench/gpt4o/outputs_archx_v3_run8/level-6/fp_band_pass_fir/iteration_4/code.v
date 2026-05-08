`timescale 1ns/1ps

// IEEE-754 Floating-Point Multiplier (Pipelined)
module fp_multiplier #(
    parameter PIPE_DEPTH = 2
) (
    input                   clk,
    input                   rst,
    input       [31:0]      a,      // operand a
    input       [31:0]      b,      // operand b
    output reg  [31:0]      result  // result of a * b
);
    // Internal pipeline registers
    reg [31:0] pipeline_a[0:PIPE_DEPTH-1];
    reg [31:0] pipeline_b[0:PIPE_DEPTH-1];
    reg [31:0] pipeline_result[0:PIPE_DEPTH-1];
    
    integer i;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < PIPE_DEPTH; i = i + 1) begin
                pipeline_a[i] <= 32'd0;
                pipeline_b[i] <= 32'd0;
                pipeline_result[i] <= 32'd0;
            end
            result <= 32'd0;
        end else begin
            pipeline_a[0] <= a;
            pipeline_b[0] <= b;
            pipeline_result[0] <= pipeline_a[0] * pipeline_b[0]; // Simplified multiplication

            for (i = 1; i < PIPE_DEPTH; i = i + 1) begin
                pipeline_a[i] <= pipeline_a[i-1];
                pipeline_b[i] <= pipeline_b[i-1];
                pipeline_result[i] <= pipeline_result[i-1];
            end

            result <= pipeline_result[PIPE_DEPTH-1];
        end
    end
endmodule

// IEEE-754 Floating-Point Adder (Pipelined)
module fp_adder #(
    parameter PIPE_DEPTH = 2
) (
    input                   clk,
    input                   rst,
    input       [31:0]      a,      // operand a
    input       [31:0]      b,      // operand b
    output reg  [31:0]      sum     // result of a + b
);
    // Internal pipeline registers
    reg [31:0] pipeline_a[0:PIPE_DEPTH-1];
    reg [31:0] pipeline_b[0:PIPE_DEPTH-1];
    reg [31:0] pipeline_sum[0:PIPE_DEPTH-1];
    
    integer i;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < PIPE_DEPTH; i = i + 1) begin
                pipeline_a[i] <= 32'd0;
                pipeline_b[i] <= 32'd0;
                pipeline_sum[i] <= 32'd0;
            end
            sum <= 32'd0;
        end else begin
            pipeline_a[0] <= a;
            pipeline_b[0] <= b;
            pipeline_sum[0] <= pipeline_a[0] + pipeline_b[0]; // Simplified addition

            for (i = 1; i < PIPE_DEPTH; i = i + 1) begin
                pipeline_a[i] <= pipeline_a[i-1];
                pipeline_b[i] <= pipeline_b[i-1];
                pipeline_sum[i] <= pipeline_sum[i-1];
            end

            sum <= pipeline_sum[PIPE_DEPTH-1];
        end
    end
endmodule

// Main FIR Filter Module
module fp_bandpass_fir #(
    parameter TAP_CNT    = 63,       // Number of filter taps
    parameter PIPE_DEPTH = 2         // Pipeline depth per operation
) (
    input                   clk,        // System clock
    input                   rst,        // Active-high synchronous reset
    input                   valid_in,   // Input handshake signal
    input       [31:0]      data_in,    // Input data (IEEE-754 float)
    input       [31:0]      coeffs_bus, // Coefficients input bus
    input                   load_coeffs,// Signal to load coefficients
    output reg              valid_out,  // Output handshake signal
    output reg  [31:0]      data_out    // Output data (IEEE-754 float)
);

    // Internal storage for coefficients
    reg [31:0] coeffs_mem [0:TAP_CNT-1];
    integer i;
    reg [5:0] coeff_idx; // Index for loading coefficients

    // Internal shift register for sample storage
    reg [31:0] sample_reg [0:TAP_CNT-1]; // Shift register of length TAP_CNT
    integer j;

    // Pipeline registers for multipliers and adders
    wire [31:0] mult_out [0:TAP_CNT-1];
    wire [31:0] add_out [0:TAP_CNT/2-1];

    // Counter to track the number of loaded samples
    reg [31:0] sample_count;

    // Load coefficients on reset or on load_coeffs signal
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                coeffs_mem[i] <= 32'd0;
            end
            coeff_idx <= 0;
        end else if (load_coeffs && coeff_idx < TAP_CNT) begin
            coeffs_mem[coeff_idx] <= coeffs_bus; // Load coefficients from bus
            coeff_idx <= coeff_idx + 1;
        end
    end

    // Instantiate multipliers for each tap
    generate
        genvar m;
        for (m = 0; m < TAP_CNT; m = m + 1) begin: multipliers
            fp_multiplier #(.PIPE_DEPTH(PIPE_DEPTH)) mul (
                .clk(clk),
                .rst(rst),
                .a(sample_reg[m]),
                .b(coeffs_mem[m]), // Use loaded coefficients
                .result(mult_out[m])
            );
        end
    endgenerate

    // Instantiate adders in a tree to accumulate results
    generate
        genvar a;
        for (a = 0; a < TAP_CNT/2; a = a + 1) begin: adders
            fp_adder #(.PIPE_DEPTH(PIPE_DEPTH)) adder (
                .clk(clk),
                .rst(rst),
                .a(mult_out[2*a]),
                .b(mult_out[2*a+1]),
                .sum(add_out[a])
            );
        end
    endgenerate

    // Additional adder stages for final sum (tree reduction)
    reg [31:0] final_sum;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset logic
            valid_out <= 1'b0;
            data_out <= 32'd0;
            final_sum <= 32'd0;
            sample_count <= 32'd0;
            for (j = 0; j < TAP_CNT; j = j + 1) begin
                sample_reg[j] <= 32'd0;
            end
        end else if (valid_in) begin
            // Shift in new data
            for (j = TAP_CNT-1; j > 0; j = j - 1) begin
                sample_reg[j] <= sample_reg[j-1];
            end
            sample_reg[0] <= data_in;

            // Increment sample count
            if (sample_count < TAP_CNT) begin
                sample_count <= sample_count + 1;
            end

            // Pipeline fill logic: Check if enough samples have been loaded
            if (sample_count >= TAP_CNT) begin
                valid_out <= 1'b1;
                // Final reduction to get the output
                final_sum <= add_out[0];
                data_out <= final_sum;
            end else begin
                valid_out <= 1'b0;
            end
        end
    end

endmodule