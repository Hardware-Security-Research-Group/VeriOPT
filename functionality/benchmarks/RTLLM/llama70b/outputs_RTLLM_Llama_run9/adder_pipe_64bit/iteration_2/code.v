// Step 1: Define the module and its ports
// Fix: Define parameters WIDTH and DEPTH
module adder_pipe_64bit #(
    parameter WIDTH = 64, // equivalent to DATA_WIDTH
    parameter DEPTH = 16  // equivalent to STG_WIDTH
)(
    input clk,
    input rst_n,
    input i_en,
    input [WIDTH-1:0] adda,
    input [WIDTH-1:0] addb,
    output reg [WIDTH:0] result,
    output reg o_en
);

// Step 2: Define the internal registers and signals
reg [WIDTH-1:0] adda_reg, addb_reg;
// Fix: Change the width of sum_reg and carry_reg to match the WIDTH parameter
reg [WIDTH-1:0] sum_reg [(WIDTH/16)-1:0]; // pipeline stages
reg [WIDTH-1:0] carry_reg [(WIDTH/16)-1:0];
reg i_en_reg, i_en_reg2, i_en_reg3;

// Step 3: Implement the pipeline stages
// Step 3a: Synchronize the input enable signal
always @(posedge clk or negedge rst_n) begin
    // Reset the input enable signal when rst_n is low
    if (!rst_n) begin
        i_en_reg <= 1'b0;
        i_en_reg2 <= 1'b0;
        i_en_reg3 <= 1'b0;
    end else if (i_en) begin
        // Synchronize the input enable signal with the clock
        i_en_reg <= 1'b1;
        i_en_reg2 <= i_en_reg;
        i_en_reg3 <= i_en_reg2;
    end
end

// Step 3b: Store the input operands
always @(posedge clk or negedge rst_n) begin
    // Reset the input operands when rst_n is low
    if (!rst_n) begin
        adda_reg <= 'd0;
        addb_reg <= 'd0;
    end else if (i_en_reg) begin
        // Store the input operands
        adda_reg <= adda;
        addb_reg <= addb;
    end
end

// Step 3c: Calculate the sum values for pipeline stage 1
always @(posedge clk or negedge rst_n) begin
    // Reset the sum and carry signals when rst_n is low
    if (!rst_n) begin
        sum_reg[0] <= 'd0;
        carry_reg[0] <= 'd0;
    end else if (i_en_reg2) begin
        // Calculate the sum values for pipeline stage 1
        sum_reg[0] <= adda_reg[15:0] + addb_reg[15:0];
        carry_reg[0] <= (adda_reg[15:0] + addb_reg[15:0]) >> 16;
    end
end

// Step 3d: Calculate the sum values for pipeline stage 2
always @(posedge clk or negedge rst_n) begin
    // Reset the sum and carry signals when rst_n is low
    if (!rst_n) begin
        sum_reg[1] <= 'd0;
        carry_reg[1] <= 'd0;
    end else if (i_en_reg2) begin
        // Calculate the sum values for pipeline stage 2
        sum_reg[1] <= {sum_reg[0][15:0], adda_reg[31:16] + addb_reg[31:16] + carry_reg[0]};
        carry_reg[1] <= (adda_reg[31:16] + addb_reg[31:16] + carry_reg[0]) >> 16;
    end
end

// Step 3e: Calculate the sum values for pipeline stage 3
always @(posedge clk or negedge rst_n) begin
    // Reset the sum and carry signals when rst_n is low
    if (!rst_n) begin
        sum_reg[2] <= 'd0;
        carry_reg[2] <= 'd0;
    end else if (i_en_reg2) begin
        // Calculate the sum values for pipeline stage 3
        sum_reg[2] <= {sum_reg[1][15:0], adda_reg[47:32] + addb_reg[47:32] + carry_reg[1]};
        carry_reg[2] <= (adda_reg[47:32] + addb_reg[47:32] + carry_reg[1]) >> 16;
    end
end

// Step 3f: Calculate the sum values for pipeline stage 4
always @(posedge clk or negedge rst_n) begin
    // Reset the sum and carry signals when rst_n is low
    if (!rst_n) begin
        sum_reg[3] <= 'd0;
        carry_reg[3] <= 'd0;
    end else if (i_en_reg2) begin
        // Calculate the sum values for pipeline stage 4
        sum_reg[3] <= {sum_reg[2][15:0], adda_reg[63:48] + addb_reg[63:48] + carry_reg[2]};
        carry_reg[3] <= (adda_reg[63:48] + addb_reg[63:48] + carry_reg[2]) >> 16;
    end
end

// Step 4: Update the output enable signal
always @(posedge clk or negedge rst_n) begin
    // Reset the output enable signal when rst_n is low
    if (!rst_n) begin
        o_en <= 1'b0;
    end else if (i_en_reg3) begin
        // Update the output enable signal
        o_en <= 1'b1;
    end
end

// Step 5: Define the output result
// Fix: Use the last sum_reg and carry_reg values to calculate the output result
assign result = {carry_reg[3], sum_reg[3]};

// Note: The module instantiation in the testbench should be updated to use the correct parameter names
// Note: The testbench should be updated as follows:
// adder_pipe_64bit #(
//     .WIDTH(DATA_WIDTH),
//     .DEPTH(STG_WIDTH)
// )
// u_pip_add64 (
//     .clk (CLK),
//     .rst_n (RST),
//     .i_en (i_en),
//     .adda (PLUS_A),
//     .addb (PLUS_B),
//     .result (SUM_OUT),
//     .o_en (o_en)
// );

// Fix: Add a comment to the design module to instruct the user to update the testbench
// Note: The user should update the testbench to use the correct parameter names

endmodule