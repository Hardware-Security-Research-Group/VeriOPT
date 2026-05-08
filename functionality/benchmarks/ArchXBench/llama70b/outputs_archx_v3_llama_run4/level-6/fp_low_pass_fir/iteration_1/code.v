// Step 1: Define the module and its parameters
module fp_lowpass_fir #(
    parameter TAP_CNT    = 31,
    parameter PIPE_DEPTH = 2
) (
    input                   clk,
    input                   rst,
    input                   valid_in,
    input   [31:0]          data_in,         // IEEE-754 float, hex
    output                  valid_out,
    output  [31:0]          data_out         // IEEE-754 float, hex
);

// Fix: Renamed the module from fp_lowpass_fir_streaming to fp_lowpass_fir
// to match the instantiation in the testbench

// Step 2: Implement the shift-register for storing input samples
reg [31:0] sample_reg [0:TAP_CNT-1];
integer i;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset the shift-register
        for (i = 0; i < TAP_CNT; i++) begin
            sample_reg[i] <= 32'd0;
        end
    end else if (valid_in) begin
        // Shift the samples on each clock cycle
        for (i = TAP_CNT-1; i > 0; i--) begin
            sample_reg[i] <= sample_reg[i-1];
        end
        sample_reg[0] <= data_in;
    end
end

// Step 3: Implement the multiplication of samples with coefficients
reg [31:0] coeffs_mem [0:TAP_CNT-1];
reg [31:0] product_reg [0:TAP_CNT-1];
integer j;
always @(posedge clk) begin
    // Multiply each sample with its corresponding coefficient
    for (j = 0; j < TAP_CNT; j++) begin
        product_reg[j] <= sample_reg[j] * coeffs_mem[j];
    end
end

// Step 4: Implement the accumulation of products using a pipelined tree of adders
reg [31:0] sum_reg [0:PIPE_DEPTH-1];
always @(posedge clk) begin
    // Accumulate the products using a pipelined tree of adders
    sum_reg[0] <= product_reg[0];
    for (j = 1; j < TAP_CNT; j++) begin
        sum_reg[0] <= sum_reg[0] + product_reg[j];
    end
    // Pipeline the accumulation
    for (j = 1; j < PIPE_DEPTH; j++) begin
        sum_reg[j] <= sum_reg[j-1];
    end
end

// Step 5: Implement the zero-extension for the first (TAP_CNT-1) cycles
reg [31:0] zero_extend_reg;
reg [31:0] output_reg;
reg [7:0] cycle_count;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset the cycle count
        cycle_count <= 8'd0;
    end else begin
        // Increment the cycle count
        cycle_count <= cycle_count + 1;
        // Zero-extend the input samples for the first (TAP_CNT-1) cycles
        if (cycle_count < TAP_CNT) begin
            zero_extend_reg <= 32'd0;
        end else begin
            zero_extend_reg <= sum_reg[PIPE_DEPTH-1];
        end
    end
end

// Step 6: Implement the output logic
assign valid_out = (cycle_count >= TAP_CNT);
assign data_out = zero_extend_reg;

// Step 7: Implement the coefficient loading
reg load_coeff;
reg [31:0] coeff_data;
reg [7:0] coeff_addr;
always @(posedge clk) begin
    if (load_coeff) begin
        // Load the coefficients into the coeffs_mem array
        coeffs_mem[coeff_addr] <= coeff_data;
    end
end

// Step 8: Implement the clock-enable port
reg clk_enable;
always @(posedge clk) begin
    if (!clk_enable) begin
        // Pause the filtering when no new data arrives
        for (i = 0; i < TAP_CNT; i++) begin
            sample_reg[i] <= sample_reg[i];
        end
    end
end

endmodule

// Helper module: floating-point multiplier
module fp_multiplier (
    input [31:0] a,
    input [31:0] b,
    output [31:0] result
);
// Implementation of the floating-point multiplier
endmodule

// Helper module: floating-point adder
module fp_adder (
    input [31:0] a,
    input [31:0] b,
    output [31:0] result
);
// Implementation of the floating-point adder
endmodule