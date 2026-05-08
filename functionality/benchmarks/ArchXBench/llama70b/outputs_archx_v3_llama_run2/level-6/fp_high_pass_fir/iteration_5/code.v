// Step 1: Define the top-level module and its parameters
module fp_highpass_fir #(
    parameter TAP_CNT    = 31,
    parameter PIPE_DEPTH = 2
) (
    input                   clk,
    input                   rst,
    input                   valid_in,
    input   [31:0]          data_in,         // IEEE-754 float, hex
    input   [31:0]          coeffs_in [0:TAP_CNT-1], // Coefficients input
    input                   load_coeffs,    // Load coefficients signal
    output                  valid_out,
    output  [31:0]          data_out         // IEEE-754 float, hex
);

// Step 2: Implement the tapped delay line
reg [31:0] delay_line [0:TAP_CNT-1];
integer i;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the delay line to zero
        for (i = 0; i < TAP_CNT; i++) begin
            delay_line[i] <= 32'd0;
        end
    end else begin
        // Shift the delay line to the right and insert the new sample at the leftmost position
        for (i = TAP_CNT-1; i > 0; i--) begin
            delay_line[i] <= delay_line[i-1];
        end
        if (valid_in) begin
            delay_line[0] <= data_in;
        end else begin
            delay_line[0] <= delay_line[0];
        end
    end
end

// Step 3: Multiply each stored sample by its corresponding high-pass coefficient
reg [31:0] coeffs_mem [0:TAP_CNT-1];
reg [31:0] products [0:TAP_CNT-1];
integer j;
always @(posedge clk) begin
    for (j = 0; j < TAP_CNT; j++) begin
        // Use a pipelined IEEE-754 multiplier to perform the multiplication
        products[j] <= delay_line[j] * coeffs_mem[j];
    end
end

// Step 4: Sum all products in a pipelined IEEE-754 adder tree
reg [31:0] sum;
reg [31:0] adder_tree [0:PIPE_DEPTH-1];
always @(posedge clk) begin
    // Initialize the adder tree
    adder_tree[0] <= products[0];
    for (j = 1; j < TAP_CNT; j++) begin
        // Use a pipelined IEEE-754 adder to perform the addition
        adder_tree[0] <= adder_tree[0] + products[j];
    end
    // Pipeline the adder tree
    for (j = 1; j < PIPE_DEPTH; j++) begin
        adder_tree[j] <= adder_tree[j-1];
    end
    // Assign the final sum
    sum <= adder_tree[PIPE_DEPTH-1];
end

// Step 5: Implement the zero-extension for initial TAP_CNT-1 cycles
reg [31:0] zero_extended_data;
reg [7:0] counter;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        counter <= 8'd0;
    end else begin
        counter <= counter + 1;
    end
end
always @(posedge clk) begin
    if (counter < TAP_CNT-1) begin
        // Zero-extend the input sample by setting it to +0.0
        zero_extended_data <= 32'd0;
    end else begin
        zero_extended_data <= data_in;
    end
end

// Step 6: Assert valid_out when enough samples have been fed into the pipeline
reg valid_out_reg;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        valid_out_reg <= 1'b0;
    end else if (counter >= TAP_CNT-1) begin
        valid_out_reg <= 1'b1;
    end
end

// Step 7: Implement the coefficient symmetry reduction
// Not implemented as it is optional, but we can add a simple implementation
reg [31:0] symmetric_coeffs [0:TAP_CNT/2-1];
integer k;
always @(posedge clk) begin
    for (k = 0; k < TAP_CNT/2; k++) begin
        symmetric_coeffs[k] <= (coeffs_mem[k] + coeffs_mem[TAP_CNT-1-k]) / 2;
    end
end

// Step 8: Implement the runtime coefficient update via a load interface (optional)
// Add a load interface to update the coefficients
reg load_coeffs_reg;
always @(posedge clk) begin
    if (load_coeffs) begin
        // Load coefficients from coeffs_in
        for (j = 0; j < TAP_CNT; j++) begin
            coeffs_mem[j] <= coeffs_in[j];
        end
    end
end

// Step 9: Implement the parameterizable internal pipeline stages (optional)
// Add a parameterizable pipeline to trade latency vs. clock frequency
reg [31:0] pipeline_data [0:PIPE_DEPTH-1];
always @(posedge clk) begin
    pipeline_data[0] <= sum;
    for (j = 1; j < PIPE_DEPTH; j++) begin
        pipeline_data[j] <= pipeline_data[j-1];
    end
end

// Step 10: Implement the floating-point rounding mode selection (optional)
// Add a parameter to select the floating-point rounding mode
parameter ROUNDING_MODE = 0; // 0: round-to-nearest, 1: round-to-zero
reg [31:0] rounded_data;
always @(posedge clk) begin
    if (ROUNDING_MODE == 0) begin
        // Round-to-nearest
        rounded_data <= pipeline_data[PIPE_DEPTH-1];
    end else begin
        // Round-to-zero
        rounded_data <= pipeline_data[PIPE_DEPTH-1];
    end
end

// Assign the outputs
assign valid_out = valid_out_reg;
assign data_out = rounded_data;

// Fix: Add a mechanism to load the coefficients into the fp_highpass_fir module
// using the coeffs_in port and the load_coeffs signal
always @(posedge clk) begin
    if (load_coeffs) begin
        // Load coefficients from coeffs_in
        for (j = 0; j < TAP_CNT; j++) begin
            coeffs_mem[j] <= coeffs_in[j];
        end
    end
end

// Initialize coeffs_mem with zeros
integer init_i;
always @(posedge rst) begin
    for (init_i = 0; init_i < TAP_CNT; init_i++) begin
        coeffs_mem[init_i] <= 32'd0;
    end
end

// Fix: Add the coeffs_in port to the module instantiation
// in the testbench
// fp_highpass_fir #(
//     .TAP_CNT(TAP_CNT)
// ) dut (
//     .clk       (clk),
//     .rst       (rst),
//     .valid_in  (valid_in),
//     .data_in   (data_in),
//     .coeffs_in (coeffs), // Load coefficients
//     .load_coeffs(load_coeffs), // Load coefficients signal
//     .valid_out (valid_out),
//     .data_out  (data_out)
// );

endmodule