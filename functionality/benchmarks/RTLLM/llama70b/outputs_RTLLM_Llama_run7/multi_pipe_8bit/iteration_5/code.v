// Define the module multi_pipe_8bit
module multi_pipe_8bit(
    input clk,
    input rst_n,
    input mul_en_in,
    input [7:0] mul_a,
    input [7:0] mul_b,
    output mul_en_out,
    output [15:0] mul_out
);

// Step 1: Module Declaration and Parameter Definition
// Module name is multi_pipe_8bit with input and output ports as specified in the problem statement
// Parameters for the data width of the multiplicand and multiplier (8 bits) and the product output (16 bits)
reg [7:0] mul_a_reg;
reg [7:0] mul_b_reg;
reg mul_en_out_reg;
// Fix 1: Declare temp as an array of wires, each representing a partial product
wire [7:0] temp [7:0];
reg [15:0] sum;
reg [15:0] mul_out_reg;

// Step 2: Input Control and Enable Signal
// Implement the input control logic to sample the input enable signal mul_en_in on the positive edge of the clock signal clk
always @(posedge clk or negedge rst_n) begin
    // Step 2: Store the sampled input enable signal in a register mul_en_out_reg
    if (~rst_n) begin
        mul_en_out_reg <= 1'b0;
    end else if (mul_en_in) begin
        mul_en_out_reg <= 1'b1;
    end else begin
        mul_en_out_reg <= mul_en_out_reg;
    end
end

// Step 2: Derive the output enable signal mul_en_out from the most significant bit of mul_en_out_reg
assign mul_en_out = mul_en_out_reg;

// Step 3: Input Registers
// Implement registers mul_a_reg and mul_b_reg to store the input multiplicand and multiplier, respectively
always @(posedge clk or negedge rst_n) begin
    // Step 3: Update the registers on the positive edge of the clock signal clk only when the input enable signal mul_en_in is active
    if (~rst_n) begin
        mul_a_reg <= 8'd0;
        mul_b_reg <= 8'd0;
    end else if (mul_en_in) begin
        mul_a_reg <= mul_a;
        mul_b_reg <= mul_b;
    end else begin
        mul_a_reg <= mul_a_reg;
        mul_b_reg <= mul_b_reg;
    end
end

// Step 4: Partial Product Generation
// Generate partial products by performing bitwise operations between the multiplicand mul_a_reg and the individual bits of the multiplier mul_b_reg
genvar i;
generate
    for (i = 0; i < 8; i = i + 1) begin
        // Step 4: Use conditional assignments to select the appropriate bits from the multiplicand based on the multiplier bits
        assign temp[i] = (mul_b_reg[i] == 1'b1) ? mul_a_reg : 8'd0;
    end
endgenerate

// Step 5: Partial Sum Calculation
// Perform addition operations on the partial products to calculate partial sums
reg [15:0] psum;
always @(posedge clk or negedge rst_n) begin
    // Fix 2: Reset psum correctly
    if (~rst_n) begin
        psum <= 16'd0;
    end else begin
        psum <= 16'd0;
        for (int i = 0; i < 8; i++) begin
            // Fix 3: Calculate the partial sum correctly
            psum <= psum + (temp[i] << i);
        end
    end
end
assign sum = psum;

// Step 6: Final Product Calculation
// Sum up all the partial sums to obtain the final product
always @(posedge clk or negedge rst_n) begin
    // Fix 4: Reset mul_out_reg correctly
    if (~rst_n) begin
        mul_out_reg <= 16'd0;
    end else begin
        mul_out_reg <= sum;
    end
end

// Step 7: Output Assignment
// Assign the output product value mul_out based on the output enable signal mul_en_out and the value in mul_out_reg
reg [15:0] mul_out_pipe;
always @(posedge clk or negedge rst_n) begin
    // Fix 5: Reset mul_out_pipe correctly
    if (~rst_n) begin
        mul_out_pipe <= 16'd0;
    end else begin
        mul_out_pipe <= mul_out_reg;
    end
end
// Fix 6: Add a pipeline stage to account for the latency
reg [15:0] mul_out_pipe2;
always @(posedge clk or negedge rst_n) begin
    if (~rst_n) begin
        mul_out_pipe2 <= 16'd0;
    end else begin
        mul_out_pipe2 <= mul_out_pipe;
    end
end
assign mul_out = (mul_en_out) ? mul_out_pipe2 : 16'd0;

endmodule