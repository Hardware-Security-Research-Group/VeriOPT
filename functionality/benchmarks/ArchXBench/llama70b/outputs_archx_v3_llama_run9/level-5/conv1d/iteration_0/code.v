// Step 1: Define the module and its parameters
module conv1d #(
    parameter DATA_W      = 8,
    parameter KERNEL_SIZE = 5,
    parameter GAIN_W      = 4
) (
    input                       clk,
    input                       rst,
    input                       valid_in,
    input      [DATA_W-1:0]     data_in,
    output                      valid_out,
    output     [DATA_W+GAIN_W-1:0] data_out
);

// Step 2: Design the shift-register tap chain
reg [DATA_W-1:0] tap_chain [KERNEL_SIZE-1:0];
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the tap chain with zeros
        for (int i = 0; i < KERNEL_SIZE; i++) begin
            tap_chain[i] <= 'd0;
        end
    end else if (valid_in) begin
        // Shift the samples through the chain on each clock cycle
        for (int i = KERNEL_SIZE-2; i >= 0; i--) begin
            tap_chain[i+1] <= tap_chain[i];
        end
        tap_chain[0] <= data_in;
    end
end

// Step 3: Implement the multiply-accumulate logic
reg [DATA_W+GAIN_W+2:0] accum;
reg [DATA_W+GAIN_W+2:0] coefficients [KERNEL_SIZE-1:0];
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the coefficients with zeros
        for (int i = 0; i < KERNEL_SIZE; i++) begin
            coefficients[i] <= 'd0;
        end
    end else begin
        // Load the coefficients (for simplicity, assume they are hardcoded)
        coefficients[0] <= 8'd1; // Example coefficient
        coefficients[1] <= 8'd2; // Example coefficient
        coefficients[2] <= 8'd3; // Example coefficient
        coefficients[3] <= 8'd4; // Example coefficient
        coefficients[4] <= 8'd5; // Example coefficient
    end
end

// Step 3: Implement the multiply-accumulate logic (continued)
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the accumulator with zeros
        accum <= 'd0;
    end else if (valid_in) begin
        // Multiply each sample in the tap chain with the corresponding coefficient
        // and accumulate the products
        accum <= 'd0;
        for (int i = 0; i < KERNEL_SIZE; i++) begin
            accum <= accum + (tap_chain[i] * coefficients[i]);
        end
    end
end

// Step 4: Implement the truncation and rounding logic
reg [DATA_W+GAIN_W-1:0] data_out_reg;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the output register with zeros
        data_out_reg <= 'd0;
    end else if (valid_in) begin
        // Truncate the accumulated sum to DATA_W+GAIN_W bits
        // and round the result
        data_out_reg <= accum[DATA_W+GAIN_W-1:0];
    end
end

// Step 5: Design the output logic
assign valid_out = valid_in;
assign data_out = data_out_reg;

// Step 6: Implement the coefficient loading logic (optional)
// For simplicity, assume the coefficients are hardcoded

// Step 7: Implement the power gating logic (optional)
// For simplicity, assume the power gating logic is not implemented

endmodule