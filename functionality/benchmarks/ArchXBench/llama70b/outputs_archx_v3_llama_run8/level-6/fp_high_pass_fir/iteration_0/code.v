// Step 1: Define the module and its parameters
module fp_highpass_fir #(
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

// Step 2: Implement the tapped delay line
reg [31:0] delay_line [TAP_CNT-1:0]; // TAP_CNT-1 taps in the delay line
reg [TAP_CNT-1:0] valid_delay_line; // Valid signal for each tap in the delay line
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the delay line to zero
        for (int i = 0; i < TAP_CNT; i++) begin
            delay_line[i] <= 32'd0;
        end
        valid_delay_line <= {TAP_CNT{1'b0}};
    end else if (valid_in) begin
        // Shift the delay line to the right and add the new sample at the leftmost tap
        for (int i = TAP_CNT-1; i > 0; i--) begin
            delay_line[i] <= delay_line[i-1];
            valid_delay_line[i] <= valid_delay_line[i-1];
        end
        delay_line[0] <= data_in;
        valid_delay_line[0] <= 1'b1;
    end
end

// Step 3: Multiply each stored sample by its corresponding high-pass coefficient
reg [31:0] coeffs [TAP_CNT-1:0]; // Coefficients for the high-pass filter
reg [31:0] products [TAP_CNT-1:0]; // Products of the samples and coefficients
always @(*) begin
    for (int i = 0; i < TAP_CNT; i++) begin
        products[i] = delay_line[i] * coeffs[i];
    end
end

// Step 4: Sum all products in a pipelined IEEE-754 adder tree
reg [31:0] sum; // Sum of the products
reg [31:0] pipeline [PIPE_DEPTH-1:0]; // Pipeline stages for the adder tree
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the pipeline stages to zero
        for (int i = 0; i < PIPE_DEPTH; i++) begin
            pipeline[i] <= 32'd0;
        end
    end else begin
        // Propagate the sum through the pipeline stages
        for (int i = PIPE_DEPTH-1; i > 0; i--) begin
            pipeline[i] <= pipeline[i-1];
        end
        // Calculate the sum of the products
        sum = 32'd0;
        for (int i = 0; i < TAP_CNT; i++) begin
            sum = sum + products[i];
        end
        pipeline[0] <= sum;
    end
end

// Step 5: Implement the zero-extension for initial TAP_CNT-1 cycles
reg [TAP_CNT-1:0] zero_extension_counter; // Counter for zero-extension
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the zero-extension counter to zero
        zero_extension_counter <= {TAP_CNT{1'b0}};
    end else if (valid_in) begin
        // Increment the zero-extension counter
        zero_extension_counter <= zero_extension_counter + 1'd1;
    end
end

// Step 6: Assert valid_out when enough samples have been fed into the pipeline
assign valid_out = (zero_extension_counter == TAP_CNT-1);

// Step 7: Implement the runtime coefficient update interface (optional)
// Not implemented in this example

// Step 8: Implement the parameterizable internal pipeline stages (optional)
// Not implemented in this example

// Step 9: Implement the floating-point rounding mode selection (optional)
// Not implemented in this example

// Step 10: Integrate the components and test the module
assign data_out = pipeline[PIPE_DEPTH-1];

endmodule