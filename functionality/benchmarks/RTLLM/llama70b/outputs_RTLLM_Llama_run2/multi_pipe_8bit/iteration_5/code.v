// Step 1: Module Declaration
module multi_pipe_8bit(
    input clk,
    input rst_n,
    input mul_en_in,
    input [7:0] mul_a,
    input [7:0] mul_b,
    output reg mul_en_out,
    output reg [15:0] mul_out
);

// Step 2: Input Control and Enable Signal Handling
// Declare registers for storing the input enable signal
reg mul_en_out_reg;
// Fix: Update the input enable signal register on the positive edge of the clock
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        mul_en_out_reg <= 1'b0;
    end else if (counter == 4'd8) begin
        // Fix: Set the output enable signal high when the counter reaches 8
        mul_en_out_reg <= 1'b1;
    end else begin
        mul_en_out_reg <= 1'b0;
    end
end
// Step 2b: Derive the output enable signal
assign mul_en_out = mul_en_out_reg;

// Step 3: Input Registers for Multiplicand and Multiplier
// Declare registers for storing the input multiplicand and multiplier
reg [7:0] mul_a_reg;
reg [7:0] mul_b_reg;
// Fix: Update the input registers on the positive edge of the clock when the input enable signal is active
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        mul_a_reg <= 8'd0;
        mul_b_reg <= 8'd0;
    end else if (mul_en_in) begin
        mul_a_reg <= mul_a;
        mul_b_reg <= mul_b;
    end
end

// Step 4: Partial Product Generation
// Declare wires for storing the partial products
wire [15:0] temp [7:0];
genvar i;
generate
    for (i = 0; i < 8; i = i + 1) begin
        // Fix: Shift the multiplicand by i bits and add it to the partial product
        assign temp[i] = (mul_b_reg[i] == 1'b1) ? (mul_a_reg << i) : 16'd0;
    end
endgenerate

// Step 5 & 6: Partial Sum Calculation and Final Product Calculation
// Declare registers for storing the partial sums and the final product
reg [15:0] sum [7:0];
reg [15:0] mul_out_reg;
integer j;
reg [3:0] counter; // Fix: Declare counter as 4 bits
// Fix: Update the partial sum and final product registers on the positive edge of the clock
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        for (j = 0; j < 8; j = j + 1) begin
            sum[j] <= 16'd0;
        end
        mul_out_reg <= 16'd0;
        counter <= 4'd0; // Fix: Initialize counter to 0
    end else if (counter < 4'd8) begin
        // Fix: Increment the counter on each clock cycle
        counter <= counter + 4'd1;
        if (mul_en_in) begin
            sum[0] <= temp[0];
            for (j = 1; j < 8; j = j + 1) begin
                // Fix: Calculate the partial sums by adding the previous partial sum to the current partial product
                sum[j] <= (sum[j-1] + temp[j]) % 16'd65536; // Fix: Handle overflow
            end
            mul_out_reg <= sum[7];
        end else begin
            sum[0] <= sum[0];
            for (j = 1; j < 8; j = j + 1) begin
                sum[j] <= sum[j];
            end
            mul_out_reg <= mul_out_reg;
        end
    end
end

// Step 7: Output Assignment
// Assign the output product value based on the output enable signal and the value in the final product register
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        mul_out <= 16'd0;
    end else if (mul_en_out) begin
        mul_out <= mul_out_reg;
    end else begin
        mul_out <= 16'd0;
    end
end

endmodule