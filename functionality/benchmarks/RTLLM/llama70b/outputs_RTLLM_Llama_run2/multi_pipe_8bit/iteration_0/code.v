module multi_pipe_8bit(
    input clk,
    input rst_n,
    input mul_en_in,
    input [7:0] mul_a,
    input [7:0] mul_b,
    output reg mul_en_out,
    output reg [15:0] mul_out
);

// Step 1: Module Declaration and Input/Output Port Definition
// Already defined above

// Step 2: Input Control and Enable Signal Generation
reg mul_en_out_reg;
always @(posedge clk or negedge rst_n) begin
    // Step 2: Sample the input enable signal and store it in mul_en_out_reg
    if (~rst_n) begin
        mul_en_out_reg <= 1'b0;
    end else begin
        mul_en_out_reg <= mul_en_in;
    end
end

// Step 3: Input Registers for Multiplicand and Multiplier
reg [7:0] mul_a_reg;
reg [7:0] mul_b_reg;
always @(posedge clk or negedge rst_n) begin
    // Step 3: Sample the input values and store them in the corresponding registers
    if (~rst_n) begin
        mul_a_reg <= 8'b0;
        mul_b_reg <= 8'b0;
    end else if (mul_en_in) begin
        mul_a_reg <= mul_a;
        mul_b_reg <= mul_b;
    end
end

// Step 4: Partial Product Generation
wire [15:0] temp [7:0];
genvar i;
generate
    for (i = 0; i < 8; i++) begin
        // Step 4: Perform bitwise operations between the multiplicand and the individual bits of the multiplier
        assign temp[i] = (i == 0) ? {8'b0, mul_a_reg} : (i == 1) ? {7'b0, mul_a_reg, 1'b0} : 
                             (i == 2) ? {6'b0, mul_a_reg, 2'b0} : (i == 3) ? {5'b0, mul_a_reg, 3'b0} : 
                             (i == 4) ? {4'b0, mul_a_reg, 4'b0} : (i == 5) ? {3'b0, mul_a_reg, 5'b0} : 
                             (i == 6) ? {2'b0, mul_a_reg, 6'b0} : {1'b0, mul_a_reg, 7'b0};
    end
endgenerate

// Step 5: Partial Sum Calculation
reg [15:0] sum [7:0];
always @(posedge clk or negedge rst_n) begin
    // Step 5: Perform addition operations on the partial products to calculate the partial sums
    if (~rst_n) begin
        for (int i = 0; i < 8; i++) begin
            sum[i] <= 16'b0;
        end
    end else begin
        sum[0] <= temp[0];
        for (int i = 1; i < 8; i++) begin
            sum[i] <= sum[i-1] + temp[i];
        end
    end
end

// Step 6: Final Product Calculation
reg [15:0] mul_out_reg;
always @(posedge clk or negedge rst_n) begin
    // Step 6: Sum up all the partial sums to obtain the final product
    if (~rst_n) begin
        mul_out_reg <= 16'b0;
    end else begin
        mul_out_reg <= sum[7];
    end
end

// Step 7: Output Assignment
always @(*) begin
    // Step 7: Assign the output product value based on the output enable signal and the value in mul_out_reg
    if (mul_en_out_reg) begin
        mul_out <= mul_out_reg;
        mul_en_out <= 1'b1;
    end else begin
        mul_out <= 16'b0;
        mul_en_out <= 1'b0;
    end
end

endmodule