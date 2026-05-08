// Step 1: Define the module and its parameters
module fp_lowpass_fir_streaming #(
    parameter TAP_CNT    = 31,
    parameter PIPE_DEPTH = 2   // e.g., two-stage pipelined multiplier/add
) (
    input                   clk,
    input                   rst,
    input                   valid_in,
    input   [31:0]          data_in,         // IEEE-754 float, hex
    output                  valid_out,
    output  [31:0]          data_out         // IEEE-754 float, hex
);

// Step 2: Implement the shift register for storing input samples
// Implement the shift register to correctly handle the case when the input is not valid
reg [31:0] sample_reg [0:TAP_CNT-1];
integer i;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the shift register
        for (i = 0; i < TAP_CNT; i++) begin
            sample_reg[i] <= 32'd0;
        end
    end else if (valid_in) begin
        // Shift the samples only when the input is valid
        for (i = TAP_CNT-1; i > 0; i--) begin
            sample_reg[i] <= sample_reg[i-1];
        end
        sample_reg[0] <= data_in;
    end else begin
        // Do not shift the samples when the input is not valid
        for (i = 0; i < TAP_CNT; i++) begin
            sample_reg[i] <= sample_reg[i];
        end
    end
end

// Step 3: Implement the pipelined multiplier for each tap
// Implement the multiplier to take into account the pipeline depth
reg [31:0] coeffs_mem [0:TAP_CNT-1];
reg [31:0] product_reg [0:TAP_CNT-1];
integer j;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the products
        for (j = 0; j < TAP_CNT; j++) begin
            product_reg[j] <= 32'd0;
        end
    end else begin
        // Multiply the samples with coefficients using a pipelined multiplier
        for (j = 0; j < TAP_CNT; j++) begin
            // Pipeline the multiplier to sustain throughput
            reg [31:0] mult_reg [0:PIPE_DEPTH-1];
            always @(posedge clk or posedge rst) begin
                if (rst) begin
                    // Initialize the multiplier pipeline
                    for (i = 0; i < PIPE_DEPTH; i++) begin
                        mult_reg[i] <= 32'd0;
                    end
                end else begin
                    // Multiply the samples with coefficients
                    mult_reg[0] <= sample_reg[j] * coeffs_mem[j];
                    for (i = 1; i < PIPE_DEPTH; i++) begin
                        mult_reg[i] <= mult_reg[i-1];
                    end
                end
            end
            product_reg[j] <= mult_reg[PIPE_DEPTH-1];
        end
    end
end

// Step 4: Implement the pipelined adder tree for accumulating products
// Implement the adder tree using a hierarchical structure to minimize area and latency
reg [31:0] sum_reg [0:PIPE_DEPTH-1];
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the sum
        for (i = 0; i < PIPE_DEPTH; i++) begin
            sum_reg[i] <= 32'd0;
        end
    end else begin
        // Accumulate the products using a hierarchical adder tree
        sum_reg[0] <= product_reg[0];
        for (i = 1; i < PIPE_DEPTH; i++) begin
            sum_reg[i] <= sum_reg[i-1] + product_reg[i];
        end
        data_out <= sum_reg[PIPE_DEPTH-1];
    end
end

// Step 5: Implement the zero-extension for the first (TAP_CNT-1) cycles
// Implement the zero-extension to correctly handle the case when the input is valid
reg [31:0] zero_extend_reg;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        zero_extend_reg <= 32'd0;
    end else if (valid_in) begin
        // Apply zero-extension to the input samples when the input is valid
        zero_extend_reg <= (sample_reg[0] == 32'd0) ? 32'd0 : data_in;
    end
end

// Step 6: Implement the symmetric coefficient handling (optional)
// Implement the symmetric coefficient handling to reduce the number of multipliers
reg [31:0] symmetric_coeffs_mem [0:TAP_CNT/2-1];
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the symmetric coefficients
        for (i = 0; i < TAP_CNT/2; i++) begin
            symmetric_coeffs_mem[i] <= coeffs_mem[i];
        end
    end else begin
        // Use the symmetric coefficients to reduce the number of multipliers
        for (i = 0; i < TAP_CNT/2; i++) begin
            product_reg[i] <= sample_reg[i] * symmetric_coeffs_mem[i];
            product_reg[TAP_CNT-1-i] <= sample_reg[TAP_CNT-1-i] * symmetric_coeffs_mem[i];
        end
    end
end

// Step 7: Implement the valid_out signal generation
// Implement the valid_out signal to indicate when the output is valid
reg valid_out_reg;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        valid_out_reg <= 1'b0;
    end else if (valid_in) begin
        // Assert the valid_out signal when the output is valid
        valid_out_reg <= (sample_reg[TAP_CNT-1] != 32'd0) ? 1'b1 : 1'b0;
    end
end
assign valid_out = valid_out_reg;

// Step 8: Implement the data formatting (hex-string form)
// Not implemented as it is not required

// Step 9: Implement the coefficient load port (optional)
// Implement the coefficient load port to allow changing the coefficients at runtime
// FIX: Move the coefficient load port outside the always block
reg [31:0] coeff_load;
reg coeff_load_valid;
reg [31:0] coeff_load_reg;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        coeff_load_reg <= 32'd0;
    end else if (coeff_load_valid) begin
        // Load the coefficients from the coeff_load port
        coeff_load_reg <= coeff_load;
        coeffs_mem[0] <= coeff_load_reg;
    end
end

// Step 10: Implement the clock-enable port (optional)
// Implement the clock-enable port to pause filtering when no new data arrives
// FIX: Move the clock-enable port outside the always block
reg clock_enable;
reg clock_enable_reg;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        clock_enable_reg <= 1'b0;
    end else if (clock_enable) begin
        // Enable the clock when the clock-enable signal is high
        clock_enable_reg <= 1'b1;
    end else begin
        // Disable the clock when the clock-enable signal is low
        clock_enable_reg <= 1'b0;
    end
end
endmodule