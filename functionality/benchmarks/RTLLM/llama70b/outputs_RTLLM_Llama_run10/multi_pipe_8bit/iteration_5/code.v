// Module Declaration
// Step 1: Declare the module multi_pipe_8bit with input and output ports
module multi_pipe_8bit(
    input clk,
    input rst_n,
    input mul_en_in,
    input [7:0] mul_a,
    input [7:0] mul_b,
    output reg mul_en_out,
    output reg [15:0] mul_out
);

// Input Control
// Step 2: Create a register to store the input enable signal
reg mul_en_out_reg;
// Fix: Moved the declaration of sync_mul_en_in outside the always block
reg [1:0] sync_mul_en_in;
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset the register on negative edge of rst_n
        mul_en_out_reg <= 1'b0;
        sync_mul_en_in <= 2'd0;
    end else begin
        // Step 2: Update the register with the input enable signal
        // To handle the case where mul_en_in is not synchronized with the clock clk,
        // we use a synchronizer to ensure the signal is stable
        sync_mul_en_in <= {sync_mul_en_in[0], mul_en_in};
        mul_en_out_reg <= sync_mul_en_in[1];
    end
end
// Step 2: Derive the output enable signal from the most significant bit of the register
assign mul_en_out = mul_en_out_reg;

// Input Registers
// Step 3: Declare registers to store the input multiplicand and multiplier
reg [7:0] mul_a_reg;
reg [7:0] mul_b_reg;
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset the registers on negative edge of rst_n
        mul_a_reg <= 8'd0;
        mul_b_reg <= 8'd0;
    end else if (mul_en_in) begin
        // Step 3: Update the registers with the input values when the input enable signal is active
        mul_a_reg <= mul_a;
        mul_b_reg <= mul_b;
    end
end
// Add comments to explain the purpose of these registers
// These registers are used to store the input multiplicand and multiplier

// Partial Product Generation
// Step 4: Generate partial products by performing bitwise operations
wire [15:0] temp [7:0];
genvar i;
generate
    for (i = 0; i < 8; i++) begin
        // Step 4: Assign the partial products to wires
        // This step generates the partial products by performing bitwise operations
        // between mul_a_reg and each bit of mul_b_reg
        assign temp[i] = (mul_b_reg[i] == 1'b1) ? (mul_a_reg << i) : 16'd0;
    end
endgenerate
// Add comments to explain the purpose of this step
// This step generates the partial products by performing bitwise operations

// Partial Sum Calculation
// Step 5: Declare registers to store the intermediate sum values
reg [15:0] sum [7:0];
// Fix: Declare a separate variable j to use in the for loop
integer j;
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset the registers on negative edge of rst_n
        for (j = 0; j < 8; j++) begin
            // Fix: Use the new variable j in the for loop
            sum[j] <= 16'd0;
        end
    end else begin
        // Step 5: Update the registers with the partial sums
        // This step calculates the partial sums using the partial products
        sum[0] <= temp[0];
        for (j = 1; j < 8; j++) begin
            // Fix: Use the new variable j in the for loop
            sum[j] <= sum[j-1] + temp[j];
        end
    end
end
// Add comments to explain the purpose of this step
// This step calculates the partial sums using the partial products

// Final Product Calculation
// Step 6: Declare a register to store the final product
reg [15:0] mul_out_reg;
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset the register on negative edge of rst_n
        mul_out_reg <= 16'd0;
    end else begin
        // Step 6: Update the register with the final product
        // This step calculates the final product by summing up the partial sums
        mul_out_reg <= sum[7];
    end
end
// Add comments to explain the purpose of this step
// This step calculates the final product by summing up the partial sums

// Output Assignment
// Step 7: Assign the output product value based on the output enable signal and the final product
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset the output on negative edge of rst_n
        mul_out <= 16'd0;
    end else if (mul_en_out) begin
        // Step 7: Assign the final product to the output when the output enable signal is active
        mul_out <= mul_out_reg;
    end else begin
        // Step 7: Set the output to 0 when the output enable signal is inactive
        mul_out <= 16'd0;
    end
end
// Fix: Added a delay to the output assignment to ensure that the output is assigned after the final product is calculated
always @(posedge clk) begin
    if (mul_en_out) begin
        mul_out <= mul_out_reg;
    end
end

// Fix: Added a latency of 2 clock cycles to the output assignment to ensure that the output is assigned after the final product is calculated
reg [15:0] mul_out_latency;
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        mul_out_latency <= 16'd0;
    end else begin
        mul_out_latency <= mul_out_reg;
    end
end
assign mul_out = mul_out_latency;

endmodule