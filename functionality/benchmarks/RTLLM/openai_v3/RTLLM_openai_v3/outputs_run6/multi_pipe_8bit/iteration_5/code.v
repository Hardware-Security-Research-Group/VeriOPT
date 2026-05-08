// Define the main module for an 8-bit pipelined multiplier
module multi_pipe_8bit(
    input clk,                 // Clock signal
    input rst_n,               // Active-low reset signal
    input mul_en_in,           // Input enable signal
    input [7:0] mul_a,         // 8-bit multiplicand
    input [7:0] mul_b,         // 8-bit multiplier
    output reg mul_en_out,     // Output enable signal
    output reg [15:0] mul_out  // 16-bit product output
);

// Parameters
parameter WIDTH_A = 8;
parameter WIDTH_B = 8;
parameter WIDTH_OUT = 16;
parameter PIPELINE_STAGES = 8; // Adjusted for correct pipeline latency

// Registers for pipelining
reg [WIDTH_A-1:0] mul_a_reg [PIPELINE_STAGES-1:0];  // Pipeline registers for multiplicand
reg [WIDTH_B-1:0] mul_b_reg [PIPELINE_STAGES-1:0];  // Pipeline registers for multiplier
reg [WIDTH_OUT-1:0] mul_out_reg;  // Register for the final product
reg [WIDTH_OUT-1:0] sum [WIDTH_A-1:0];  // Registers for partial sums
reg [PIPELINE_STAGES-1:0] mul_en_out_reg;  // Register for output enable signal pipeline

// Declare loop variables outside always block
integer j, k;

// Step 2: Input Control Logic
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        mul_en_out_reg <= 0;
    end else begin
        // Update enable signal pipeline with adjusted stages
        mul_en_out_reg <= {mul_en_out_reg[PIPELINE_STAGES-2:0], mul_en_in};
    end
end

// Step 3: Input Registers Logic
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        mul_a_reg[0] <= 0;
        mul_b_reg[0] <= 0;
    end else if (mul_en_in) begin
        // Sample multiplicand and multiplier into pipeline
        mul_a_reg[0] <= mul_a;
        mul_b_reg[0] <= mul_b;
    end

    // Propagate through pipeline stages
    for (j = 1; j < PIPELINE_STAGES; j = j + 1) begin
        if (!rst_n) begin
            mul_a_reg[j] <= 0;
            mul_b_reg[j] <= 0;
        end else begin
            mul_a_reg[j] <= mul_a_reg[j-1];
            mul_b_reg[j] <= mul_b_reg[j-1];
        end
    end
end

// Step 4: Partial Product Generation
// Ensure generate block syntax is correct and properly placed.
wire [WIDTH_OUT-1:0] temp [WIDTH_A-1:0];
genvar i;
generate
    for (i = 0; i < WIDTH_A; i = i + 1) begin : gen_partial_product
        assign temp[i] = (mul_b_reg[PIPELINE_STAGES-1][i]) ? (mul_a_reg[PIPELINE_STAGES-1] << i) : 16'b0; // Generate partial products
    end
endgenerate

// Step 5: Partial Sum Calculation
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        for (j = 0; j < WIDTH_A; j = j + 1) begin
            sum[j] <= 0; // Reset partial sums
        end
    end else begin
        // Accumulate partial products into partial sums
        sum[0] <= temp[0];
        for (k = 1; k < WIDTH_A; k = k + 1) begin
            sum[k] <= sum[k-1] + temp[k];
        end
    end
end

// Step 6: Final Product Calculation
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        mul_out_reg <= 0; // Reset final product register
    end else begin
        // Sum all partial sums to obtain the final product
        mul_out_reg <= sum[WIDTH_A-1];
    end
end

// Step 7: Output Assignment
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        mul_out <= 0; // Reset output product
        mul_en_out <= 0; // Reset output enable
    end else begin
        // Fix: Ensure mul_out and mul_en_out are synchronized with pipeline latency
        mul_out <= (mul_en_out_reg[PIPELINE_STAGES-1]) ? mul_out_reg : 16'b0;
        mul_en_out <= mul_en_out_reg[PIPELINE_STAGES-1];
    end
end

endmodule