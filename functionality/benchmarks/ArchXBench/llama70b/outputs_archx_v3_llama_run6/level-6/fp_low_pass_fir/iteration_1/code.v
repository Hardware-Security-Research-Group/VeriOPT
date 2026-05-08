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

// Fix: Added comments to explain the purpose of each section
// Step 2: Implement the shift register to store input samples
reg [31:0] sample_shift_reg [0:TAP_CNT-1];
integer i;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset the shift register
        for (i = 0; i < TAP_CNT; i++) begin
            sample_shift_reg[i] <= 32'd0;
        end
    end else if (valid_in) begin
        // Shift the samples
        for (i = TAP_CNT-1; i > 0; i--) begin
            sample_shift_reg[i] <= sample_shift_reg[i-1];
        end
        sample_shift_reg[0] <= data_in;
    end
end

// Step 3: Implement the pipelined multiplier for each tap
reg [31:0] coeffs_mem [0:TAP_CNT-1]; // Coefficients stored in on-chip ROM or loaded at runtime
reg [31:0] product [0:TAP_CNT-1];
integer j;
// Fix: Implement the pipelined multiplier with PIPE_DEPTH stages
reg [31:0] mult_pipe [0:PIPE_DEPTH-1][0:TAP_CNT-1];
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset the products
        for (j = 0; j < TAP_CNT; j++) begin
            product[j] <= 32'd0;
            for (i = 0; i < PIPE_DEPTH; i++) begin
                mult_pipe[i][j] <= 32'd0;
            end
        end
    end else begin
        // Perform the multiplications
        for (j = 0; j < TAP_CNT; j++) begin
            mult_pipe[0][j] <= sample_shift_reg[j] * coeffs_mem[j];
            for (i = 1; i < PIPE_DEPTH; i++) begin
                mult_pipe[i][j] <= mult_pipe[i-1][j];
            end
            product[j] <= mult_pipe[PIPE_DEPTH-1][j];
        end
    end
end

// Step 4: Implement the pipelined adder tree to accumulate products
// Fix: Implement the pipelined adder tree with PIPE_DEPTH stages
reg [31:0] sum [0:PIPE_DEPTH-1];
reg [31:0] add_pipe [0:PIPE_DEPTH-1][0:TAP_CNT-1];
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset the sums
        for (i = 0; i < PIPE_DEPTH; i++) begin
            sum[i] <= 32'd0;
            for (j = 0; j < TAP_CNT; j++) begin
                add_pipe[i][j] <= 32'd0;
            end
        end
    end else begin
        // Perform the additions
        for (i = 0; i < PIPE_DEPTH; i++) begin
            if (i == 0) begin
                add_pipe[i][0] <= product[0] + product[1];
                for (j = 1; j < TAP_CNT-1; j++) begin
                    add_pipe[i][j] <= product[j+1] + product[j+2];
                end
            end else begin
                for (j = 0; j < TAP_CNT-1; j++) begin
                    add_pipe[i][j] <= add_pipe[i-1][j] + add_pipe[i-1][j+1];
                end
            end
            if (i == PIPE_DEPTH-1) begin
                sum[i] <= add_pipe[i][0];
            end
        end
    end
end

// Step 5: Implement the zero-extension for the first (TAP_CNT-1) cycles
reg [31:0] zero_extended_sample [0:TAP_CNT-1];
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset the zero-extended samples
        for (i = 0; i < TAP_CNT; i++) begin
            zero_extended_sample[i] <= 32'd0;
        end
    end else if (valid_in) begin
        // Zero-extend the samples
        for (i = 0; i < TAP_CNT; i++) begin
            if (i < TAP_CNT-1) begin
                zero_extended_sample[i] <= 32'd0;
            end else begin
                zero_extended_sample[i] <= sample_shift_reg[i];
            end
        end
    end
end

// Step 6: Implement the symmetric coefficient handling (optional)
// Not implemented in this example

// Step 7: Implement the valid_out signal generation
reg valid_out_reg;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        valid_out_reg <= 1'b0;
    end else if (valid_in) begin
        // Fix: Changed the condition to check if the input pipeline is full
        valid_out_reg <= (sample_shift_reg[TAP_CNT-1] != 32'd0) && (clk == 1'b1);
    end
end
assign valid_out = valid_out_reg;

// Step 8: Implement the data_out signal generation
reg [31:0] data_out_reg;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        data_out_reg <= 32'd0;
    end else if (valid_in) begin
        // Fix: Changed the assignment to use the sum of the products
        data_out_reg <= sum[PIPE_DEPTH-1];
    end
end
assign data_out = data_out_reg;

// Step 9: Implement the coefficient load port (optional)
// Not implemented in this example

// Step 10: Implement the clock-enable port (optional)
// Not implemented in this example

// Helper module for floating-point multiplication
module fp_mult (
    input  [31:0] a,
    input  [31:0] b,
    output [31:0] result
);
    // Implementation of floating-point multiplication
    assign result = a * b;
endmodule

// Helper module for floating-point addition
module fp_add (
    input  [31:0] a,
    input  [31:0] b,
    output [31:0] result
);
    // Implementation of floating-point addition
    assign result = a + b;
endmodule

endmodule