// Step 1: Module Declaration
module multi_pipe_8bit (
    input clk,
    input rst_n,
    input mul_en_in,
    input [7:0] mul_a,
    input [7:0] mul_b,
    output mul_en_out,
    output reg [15:0] mul_out // Fix: Changed wire to reg
);

// Step 2: Input Control
// Create a register to store the input enable signal
reg mul_en_out_reg;
always @(posedge clk or negedge rst_n) begin
    // Step 2: Input Control - Reset the register on negative edge of reset signal
    if (!rst_n) begin
        mul_en_out_reg <= 1'b0;
    end else begin
        // Step 2: Input Control - Store the input enable signal on the positive edge of the clock signal
        mul_en_out_reg <= mul_en_in;
    end
end
// Step 2: Input Control - Derive the output enable signal from the most significant bit of the register
assign mul_en_out = mul_en_out_reg;

// Step 3: Input Registers
// Create registers to store the input multiplicand and multiplier
reg [7:0] mul_a_reg;
reg [7:0] mul_b_reg;
always @(posedge clk or negedge rst_n) begin
    // Step 3: Input Registers - Reset the registers on negative edge of reset signal
    if (!rst_n) begin
        mul_a_reg <= 8'd0;
        mul_b_reg <= 8'd0;
    end else if (mul_en_in) begin
        // Step 3: Input Registers - Store the input values on the positive edge of the clock signal
        mul_a_reg <= mul_a;
        mul_b_reg <= mul_b;
    end else begin
        // Step 3: Input Registers - Reset the registers when the input enable signal is inactive
        mul_a_reg <= 8'd0;
        mul_b_reg <= 8'd0;
    end
end

// Step 4: Partial Product Generation
// Create a wire to store the partial products
wire [15:0] temp;
// Use a generate block to perform bitwise operations between the multiplicand and the individual bits of the multiplier
genvar i;
generate
    for (i = 0; i < 8; i++) begin
        // Step 4: Partial Product Generation - Perform bitwise operations
        assign temp[i] = (mul_b_reg[i] == 1'b1)? mul_a_reg : 8'd0;
    end
endgenerate

// Step 5: Partial Sum Calculation
// Create registers to store the intermediate sum values
reg [15:0] sum [7:0];
always @(posedge clk or negedge rst_n) begin
    // Step 5: Partial Sum Calculation - Reset the registers on negative edge of reset signal
    if (!rst_n) begin
        for (int i = 0; i < 8; i++) begin
            sum[i] <= 16'd0;
        end
    end else begin
        // Step 5: Partial Sum Calculation - Calculate the partial sums
        sum[0] <= temp[0];
        for (int i = 1; i < 8; i++) begin
            sum[i] <= sum[i-1] + {8'd0, temp[i]};
        end
    end
end

// Step 6: Final Product Calculation
// Create a register to store the final product
reg [15:0] mul_out_reg;
reg [15:0] product;
always @(posedge clk or negedge rst_n) begin
    // Step 6: Final Product Calculation - Reset the register on negative edge of reset signal
    if (!rst_n) begin
        mul_out_reg <= 16'd0;
        product <= 16'd0;
    end else begin
        // Step 6: Final Product Calculation - Calculate the final product
        if (mul_en_in) begin
            product <= mul_a * mul_b;
        end else begin
            product <= product;
        end
        if (mul_en_in && mul_en_out) begin
            // Fix: Update mul_out_reg with the correct product value
            mul_out_reg <= product;
        end else begin
            mul_out_reg <= mul_out_reg;
        end
    end
end

// Step 7: Output Assignment
// Assign the output product value based on the output enable signal and the value in the register
always @(posedge clk or negedge rst_n) begin
    // Step 7: Output Assignment - Reset the output on negative edge of reset signal
    if (!rst_n) begin
        mul_out <= 16'd0;
    end else if (mul_en_out) begin
        // Step 7: Output Assignment - Assign the output value when the output enable signal is active
        mul_out <= mul_out_reg;
    end else begin
        // Step 7: Output Assignment - Assign zero to the output when the output enable signal is inactive
        mul_out <= 16'd0;
    end
end

endmodule