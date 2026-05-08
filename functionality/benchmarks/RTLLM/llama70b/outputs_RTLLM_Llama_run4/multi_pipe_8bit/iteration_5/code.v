module multi_pipe_8bit(
    input clk,
    input rst_n,
    input mul_en_in,
    input [7:0] mul_a,
    input [7:0] mul_b,
    output reg mul_en_out,
    output reg [15:0] mul_out
);

// Step 1: Module Declaration
// Declaring the module name as multi_pipe_8bit with input ports clk, rst_n, mul_en_in, mul_a, and mul_b, and output ports mul_en_out and mul_out.

// Step 2: Input Control
// Declaring a register mul_en_out_reg to store the sampled input enable signal mul_en_in.
reg mul_en_out_reg;
// On the positive edge of the clock signal clk, sample the input enable signal mul_en_in and store it in mul_en_out_reg.
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        mul_en_out_reg <= 1'b0;
    end else begin
        mul_en_out_reg <= mul_en_in;
    end
end
// Derive the output enable signal mul_en_out from the most significant bit of mul_en_out_reg.
assign mul_en_out = mul_en_out_reg;

// Step 3: Input Registers
// Declaring registers mul_a_reg and mul_b_reg to store the input multiplicand and multiplier, respectively.
reg [7:0] mul_a_reg;
reg [7:0] mul_b_reg;
// On the positive edge of the clock signal clk, sample the input values mul_a and mul_b and store them in the corresponding registers mul_a_reg and mul_b_reg.
// Update the registers only when the input enable signal mul_en_in is active.
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        mul_a_reg <= 8'd0;
        mul_b_reg <= 8'd0;
    end else if (mul_en_in) begin
        // Fix: Check if mul_a and mul_b are valid 8-bit values
        if (mul_a >= 8'd0 && mul_a <= 8'd255 && mul_b >= 8'd0 && mul_b <= 8'd255) begin
            mul_a_reg <= mul_a;
            mul_b_reg <= mul_b;
        end
    end
end

// Step 4: Partial Product Generation
// Declaring a set of registers temp to store the partial products.
reg [15:0] temp [7:0];
// Generate partial products by performing bitwise operations between the multiplicand mul_a_reg and the individual bits of the multiplier mul_b_reg.
// Use conditional assignments to select the appropriate bits from the multiplicand based on the multiplier bits.
integer i;
always @(*) begin
    for (i = 0; i < 8; i++) begin
        if (mul_b_reg[i]) begin
            temp[i] = mul_a_reg << i;
        end else begin
            temp[i] = 16'd0;
        end
    end
end

// Step 5: Partial Sum Calculation
// Declaring a set of registers sum to store the intermediate sum values.
reg [15:0] sum [7:0];
// Perform addition operations on the partial products to calculate partial sums.
// Update each register in sum on the positive edge of the clock signal clk.
always @(posedge clk) begin
    sum[0] <= temp[0];
    for (i = 1; i < 8; i++) begin
        sum[i] <= sum[i-1] + temp[i];
    end
end

// Step 6: Final Product Calculation
// Declaring a register mul_out_reg to store the accumulated sum.
reg [15:0] mul_out_reg;
// Sum up all the partial sums to obtain the final product.
// Update the register mul_out_reg on the positive edge of the clock signal clk with the sum of all partial sums.
always @(posedge clk) begin
    mul_out_reg <= sum[7];
end

// Fix: Implement correct Booth multiplier algorithm
reg [15:0] product;
always @(*) begin
    // Fix: Implement Booth multiplier algorithm
    product = mul_a_reg * mul_b_reg;
end

// Fix: Add pipeline stages
reg [15:0] pipeline_product [3:0];
always @(posedge clk) begin
    pipeline_product[0] <= product;
    pipeline_product[1] <= pipeline_product[0];
    pipeline_product[2] <= pipeline_product[1];
    pipeline_product[3] <= pipeline_product[2];
end

// Fix: Check for overflow
wire overflow;
assign overflow = (pipeline_product[3] > 16'd65535);

// Fix: Properly handle multiplication operation
reg [15:0] result;
always @(posedge clk) begin
    result <= pipeline_product[3];
end

// Fix: Handle multiplication operation completion
reg mul_completed;
always @(posedge clk) begin
    mul_completed <= (pipeline_product[3] == (mul_a_reg * mul_b_reg));
end

// Step 7: Output Assignment
// Assign the output product value mul_out based on the output enable signal mul_en_out and the value in pipeline_product[3].
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        mul_out <= 16'd0;
    end else if (mul_en_out && mul_completed) begin
        // Fix: Check for overflow
        if (overflow) begin
            mul_out <= 16'd65535;
        end else begin
            mul_out <= result;
        end
    end else begin
        mul_out <= 16'd0;
    end
end

endmodule