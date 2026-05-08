// Step 1: Define the module and its parameters
module fp_highpass_fir #(
    parameter TAP_CNT = 31,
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
reg [31:0] delay_line [0:TAP_CNT-1];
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
reg [31:0] coefficients [0:TAP_CNT-1];
integer j;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize coefficients with preloaded values
        for (j = 0; j < TAP_CNT; j++) begin
            coefficients[j] <= 32'd0; // Replace with actual preloaded values
        end
    end
end

// Step 4: Implement the multiplication and addition pipeline
reg [31:0] products [0:TAP_CNT-1];
reg [31:0] sum;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize products and sum with zeros
        for (i = 0; i < TAP_CNT; i++) begin
            products[i] <= 32'd0;
        end
        sum <= 32'd0;
    end else begin
        // Multiply each stored sample by its corresponding coefficient
        for (i = 0; i < TAP_CNT; i++) begin
            products[i] <= delay_line[i] * coefficients[i];
        end
        // Sum the products in a pipelined adder tree
        sum <= products[0];
        for (i = 1; i < TAP_CNT; i++) begin
            sum <= sum + products[i];
        end
    end
end

// Step 5: Implement the zero-extension and initial latency handling
reg [31:0] output_data;
reg valid_output;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize output data and valid signal with zeros
        output_data <= 32'd0;
        valid_output <= 1'b0;
    end else if (valid_in) begin
        // Zero-extend input samples for initial TAP_CNT-1 cycles
        if (i < TAP_CNT-1) begin
            output_data <= 32'd0;
        end else begin
            output_data <= sum;
        end
        // Assert valid output signal when enough samples have been fed into pipeline
        if (i >= TAP_CNT-1) begin
            valid_output <= 1'b1;
        end else begin
            valid_output <= 1'b0;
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