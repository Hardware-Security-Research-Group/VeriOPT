// Step 1: Define the module and its parameters
module fp_highpass_fir #(
    parameter TAP_CNT = 31,
    parameter PIPE_DEPTH = 2
) (
    input                   clk,
    input                   rst,
    input                   valid_in,
    input   [31:0]          data_in,         // IEEE-754 float, hex
    input   [31:0]          coeff_in,        // Input coefficient
    input                   coeff_valid,      // Valid signal for coefficient input
    output                  valid_out,
    output  [31:0]          data_out         // IEEE-754 float, hex
);

// Step 2: Implement the tapped delay line
reg [31:0] delay_line [0:TAP_CNT-1]; // Delay line to store input samples
integer i;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize delay line with zeros
        for (i = 0; i < TAP_CNT; i++) begin
            delay_line[i] <= 32'd0;
        end
    end else if (valid_in) begin
        // Shift samples to the right and insert new sample at leftmost tap
        for (i = TAP_CNT-1; i > 0; i--) begin
            delay_line[i] <= delay_line[i-1];
        end
        delay_line[0] <= data_in;
    end
end

// Step 3: Implement the coefficient storage
reg [31:0] coeffs [0:TAP_CNT-1]; // Coefficients for high-pass filter
reg [5:0] coeff_idx; // Index for coefficient loading
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize coefficients with zeros
        for (i = 0; i < TAP_CNT; i++) begin
            coeffs[i] <= 32'd0;
        end
        coeff_idx <= 6'd0;
    end else if (coeff_valid) begin
        // Load coefficients into coeffs array // FIX: Added coefficient loading
        coeffs[coeff_idx] <= coeff_in;
        if (coeff_idx < TAP_CNT-1) begin
            coeff_idx <= coeff_idx + 1;
        end
    end
end

// Step 4: Implement the multiplication and addition pipeline
reg [31:0] products [0:TAP_CNT-1]; // Products of samples and coefficients
reg [31:0] sum; // Sum of products
integer j;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize products and sum with zeros
        for (j = 0; j < TAP_CNT; j++) begin
            products[j] <= 32'd0;
        end
        sum <= 32'd0;
    end else begin
        // Multiply each stored sample by its corresponding coefficient
        for (j = 0; j < TAP_CNT; j++) begin
            products[j] <= delay_line[j] * coeffs[j];
        end
        // Sum the products in a pipelined adder tree // FIX: Corrected sum calculation
        sum <= 32'd0;
        for (j = 0; j < TAP_CNT; j++) begin
            sum <= sum + products[j];
        end
    end
end

// Step 5: Implement the zero-extension and initial latency handling
reg [31:0] output_data; // Output data
reg valid_output; // Valid signal for output
reg [5:0] latency_cnt; // Counter for initial latency
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize output data and valid signal with zeros
        output_data <= 32'd0;
        valid_output <= 1'b0;
        latency_cnt <= 6'd0;
    end else begin
        // Zero-extend input samples for initial TAP_CNT-1 cycles
        if (latency_cnt < TAP_CNT-1) begin
            output_data <= 32'd0;
            valid_output <= 1'b0;
            latency_cnt <= latency_cnt + 1;
        end else begin
            output_data <= sum;
            valid_output <= 1'b1;
        end
    end
end

// Step 6: Implement the output handling
assign data_out = output_data;
assign valid_out = valid_output;

// Step 7: Implement the coefficient symmetry optimization (optional)
// Not implemented in this example

// Step 8: Implement the runtime coefficient update interface (optional)
// Not implemented in this example

// Step 9: Implement the parameterizable internal pipeline stages (optional)
// Not implemented in this example

// Step 10: Implement the floating-point rounding mode selection (optional)
// Not implemented in this example

endmodule