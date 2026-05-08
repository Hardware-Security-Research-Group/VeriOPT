// Step 1: Module Declaration and Input/Output Ports
module multi_pipe_8bit(
    input clk,
    input rst_n,
    input mul_en_in,
    input [7:0] mul_a,
    input [7:0] mul_b,
    output mul_en_out,
    output [15:0] mul_out
);

// Step 2: Input Control
reg mul_en_out_reg; // Register to store the input enable signal
always @(posedge clk or negedge rst_n) begin
    // Step 2a: Update the input control register on the positive edge of the clock signal
    if (~rst_n) begin
        mul_en_out_reg <= 1'b0;
    end else begin
        mul_en_out_reg <= mul_en_in;
    end
end
// Step 2b: Derive the output enable signal from the most significant bit of the input control register
assign mul_en_out = mul_en_out_reg;

// Step 3: Input Registers
reg [7:0] mul_a_reg; // Register to store the input multiplicand
reg [7:0] mul_b_reg; // Register to store the input multiplier
always @(posedge clk or negedge rst_n) begin
    // Step 3a: Update the input registers on the positive edge of the clock signal
    if (~rst_n) begin
        mul_a_reg <= 8'd0;
        mul_b_reg <= 8'd0;
    end else if (mul_en_in) begin
        // Step 3b: Update the input registers only when the input enable signal is active
        mul_a_reg <= mul_a;
        mul_b_reg <= mul_b;
    end
end

// Step 4: Partial Product Generation
wire [15:0] temp; // Wire to store the partial products
genvar i;
generate
    for (i = 0; i < 8; i++) begin
        // Step 4a: Generate the partial products using bitwise operations
        assign temp[i*8 +: 8] = (mul_a_reg << i) & {8{mul_b_reg[i]}};
    end
endgenerate

// Step 5: Partial Sum Calculation
reg [15:0] sum [7:0]; // Registers to store the intermediate sum values
always @(posedge clk) begin
    // Step 5a: Update the sum registers on the positive edge of the clock signal
    for (int i = 0; i < 8; i++) begin
        if (i == 0) begin
            // Step 5b: Initialize the first sum register with the first partial product
            sum[i] <= temp[i*8 +: 8];
        end else begin
            // Step 5c: Update the remaining sum registers by adding the corresponding partial products
            sum[i] <= sum[i-1] + temp[i*8 +: 8];
        end
    end
end

// Step 6: Final Product Calculation
reg [15:0] mul_out_reg; // Register to store the final product
always @(posedge clk) begin
    // Step 6a: Update the final product register on the positive edge of the clock signal
    mul_out_reg <= sum[7];
end

// Step 7: Output Assignment
assign mul_out = mul_en_out ? mul_out_reg : 16'd0; // Step 7a: Assign the output product value based on the output enable signal

endmodule