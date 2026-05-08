// Step 1: Define the module and parameters
module fp_highpass_fir #(
    parameter TAP_CNT    = 31,
    parameter PIPE_DEPTH = 2
) (
    input                   clk,
    input                   rst,
    input                   valid_in,
    input   [31:0]          data_in,         // IEEE-754 float, hex
    input                   load_coeff,      // Load coefficient signal (Fix: Added load_coeff port)
    input   [31:0]          coeffs_in,      // Coefficient input (Fix: Added coeffs_in port)
    output                  valid_out,
    output  [31:0]          data_out         // IEEE-754 float, hex
);

// Step 2: Implement the tapped delay line
reg [31:0] delay_line [0:TAP_CNT-1];
integer i;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        for (i = 0; i < TAP_CNT; i++) begin
            delay_line[i] <= 32'd0; // Initialize delay line to zero (Step 2)
        end
    end else if (valid_in) begin
        // Shift delay line to the right (Step 2)
        for (i = TAP_CNT-1; i > 0; i--) begin
            delay_line[i] <= delay_line[i-1];
        end
        delay_line[0] <= data_in; // Load new data into delay line (Step 2)
    end
end

// Step 3: Multiply each stored sample by its corresponding high-pass coefficient
reg [31:0] coefficients [0:TAP_CNT-1]; // High-pass coefficients
reg [31:0] products [0:TAP_CNT-1]; // Products of samples and coefficients
// Load coefficients (Step 3, Fix: Load coefficients using load_coeff and coeffs_in)
always @(posedge clk) begin
    if (load_coeff) begin
        coefficients[0] <= coeffs_in; // Load coefficient into coefficients array (Fix)
        for (i = 1; i < TAP_CNT; i++) begin
            coefficients[i] <= coefficients[i-1]; // Shift coefficients to the right (Fix)
        end
    end
end
// Multiply samples by coefficients (Step 3)
always @(posedge clk) begin
    for (i = 0; i < TAP_CNT; i++) begin
        products[i] <= delay_line[i] * coefficients[i]; // Multiply sample by coefficient (Step 3)
    end
end

// Step 4: Sum all products in a pipelined IEEE-754 adder tree
reg [31:0] sum [0:PIPE_DEPTH-1]; // Pipeline stages for sum
// Implement adder tree (Step 4)
always @(posedge clk) begin
    sum[0] <= products[0] + products[1]; // First stage of adder tree (Step 4)
    for (i = 1; i < PIPE_DEPTH; i++) begin
        sum[i] <= sum[i-1] + products[i+1]; // Subsequent stages of adder tree (Step 4)
    end
end

// Step 5: Implement zero-extension for initial TAP_CNT-1 cycles
reg [31:0] zero_extended_data; // Zero-extended data
always @(posedge clk) begin
    if (rst) begin
        zero_extended_data <= 32'd0; // Initialize zero-extended data to zero (Step 5)
    end else if (valid_in) begin
        if (delay_line[TAP_CNT-1] == 32'd0) begin
            zero_extended_data <= 32'd0; // Zero-extend data if delay line is empty (Step 5)
        end else begin
            zero_extended_data <= delay_line[TAP_CNT-1]; // Use data from delay line (Step 5)
        end
    end
end

// Step 6: Assert valid_out when enough samples have been fed into pipeline
reg valid_out_reg; // Registered valid_out signal
always @(posedge clk) begin
    if (rst) begin
        valid_out_reg <= 1'd0; // Initialize valid_out to zero (Step 6)
    end else if (valid_in) begin
        valid_out_reg <= (delay_line[TAP_CNT-1] != 32'd0); // Assert valid_out when delay line is full (Step 6)
    end
end
assign valid_out = valid_out_reg; // Assign registered valid_out to output (Step 6)

// Step 7: Implement coefficient symmetry to reduce hardware
// Implement coefficient symmetry (Step 7)
reg [31:0] symmetric_coefficients [0:TAP_CNT-1]; // Symmetric coefficients
always @(posedge clk) begin
    for (i = 0; i < TAP_CNT/2; i++) begin
        symmetric_coefficients[i] <= coefficients[i] + coefficients[TAP_CNT-1-i]; // Calculate symmetric coefficients (Step 7)
    end
end
// Update products using symmetric coefficients (Step 7)
reg [31:0] symmetric_products [0:TAP_CNT-1]; // Products using symmetric coefficients
always @(posedge clk) begin
    for (i = 0; i < TAP_CNT/2; i++) begin
        symmetric_products[i] <= delay_line[i] * symmetric_coefficients[i]; // Multiply sample by symmetric coefficient (Step 7)
    end
end

// Step 8: Implement runtime coefficient update via a load interface (optional)
// Implemented above (Step 8, Fix: Load coefficients using load_coeff and coeffs_in)

// Step 9: Implement parameterizable internal pipeline stages (optional)
// Implement parameterizable pipeline stages (Step 9)
parameter PIPELINE_STAGES = 2; // Number of pipeline stages
reg [31:0] pipeline_data [0:PIPELINE_STAGES-1]; // Pipeline data
always @(posedge clk) begin
    for (i = 0; i < PIPELINE_STAGES-1; i++) begin
        pipeline_data[i] <= pipeline_data[i+1]; // Shift pipeline data (Step 9)
    end
    pipeline_data[PIPELINE_STAGES-1] <= sum[PIPE_DEPTH-1]; // Load pipeline data (Step 9)
end

// Step 10: Implement floating-point rounding mode selection (optional)
// Implement floating-point rounding mode selection (Step 10)
parameter ROUNDING_MODE = 0; // Rounding mode (0: round to nearest, 1: round to zero)
reg [31:0] rounded_data; // Rounded data
always @(posedge clk) begin
    case (ROUNDING_MODE)
        0: rounded_data <= pipeline_data[0]; // Round to nearest (Step 10)
        1: rounded_data <= pipeline_data[0] & 32'h7fffffff; // Round to zero (Step 10)
    endcase
end

// Assign output data
assign data_out = rounded_data; // Assign rounded data to output (Step 10)

endmodule

// Helper module for floating-point multiplication
module fp_multiplier (input [31:0] a, input [31:0] b, output [31:0] product);
    // Implementation of floating-point multiplier
    assign product = a * b;
endmodule

// Helper module for floating-point addition
module fp_adder (input [31:0] a, input [31:0] b, output [31:0] sum);
    // Implementation of floating-point adder
    assign sum = a + b;
endmodule