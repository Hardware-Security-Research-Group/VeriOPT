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
reg [DATA_W-1:0] tap_chain [KERNEL_SIZE-1:0]; // Shift-register tap chain
integer i;
always @(posedge clk or posedge rst) begin
    // Step 8: Implement the reset logic
    if (rst) begin
        for (i = 0; i < KERNEL_SIZE; i++) begin
            tap_chain[i] <= 0;
        end
    end else if (valid_in) begin
        // Shift the samples through the tap chain on every clock cycle
        for (i = KERNEL_SIZE-1; i > 0; i--) begin
            tap_chain[i] <= tap_chain[i-1];
        end
        tap_chain[0] <= data_in;
    end else begin
        // Fix: reset tap_chain when valid_in is not asserted
        for (i = 0; i < KERNEL_SIZE; i++) begin
            tap_chain[i] <= 0;
        end
    end
end

// Step 3: Implement the multiply-accumulate operation
reg [DATA_W+GAIN_W+3:0] product; // Product register
reg [DATA_W+GAIN_W+3:0] sum; // Sum register
reg [DATA_W-1:0] coefficients [KERNEL_SIZE-1:0]; // Coefficients
always @(posedge clk) begin
    // Multiply each sample in the tap chain with the corresponding coefficient
    product <= 0;
    for (i = 0; i < KERNEL_SIZE; i++) begin
        product <= product + (tap_chain[i] * coefficients[i]);
    end
    // Accumulate the products in a separate register
    sum <= product;
end

// Step 4: Handle edge cases
// For simplicity, we'll use zero-padding
reg [DATA_W-1:0] edge_sample; // Edge sample
always @(posedge clk) begin
    // Assign the edge sample to the output
    edge_sample <= 0;
end

// Step 5: Implement the coefficient loading interface (optional)
// We'll assume the coefficients are hard-coded for simplicity
initial begin
    coefficients[0] = 1; // Coefficient 1
    coefficients[1] = 2; // Coefficient 2
    coefficients[2] = 3; // Coefficient 3
    coefficients[3] = 2; // Coefficient 4
    coefficients[4] = 1; // Coefficient 5
end

// Step 6: Implement the power gating enable signal
reg enable; // Enable signal
always @(posedge clk) begin
    // Assert the enable signal when the module is active
    enable <= valid_in;
end

// Step 7: Implement the output logic
reg [DATA_W+GAIN_W-1:0] data_out_reg; // internal reg for data_out
reg valid_out_reg; // internal reg for valid_out
always @(posedge clk) begin
    // Assign the convolved sample to the output
    data_out_reg <= sum[DATA_W+GAIN_W-1:0];
    // Assign the valid signal to the output
    valid_out_reg <= valid_in;
end
assign data_out = data_out_reg; // Fix: assign data_out_reg to data_out
assign valid_out = valid_out_reg; // Fix: assign valid_out_reg to valid_out

endmodule