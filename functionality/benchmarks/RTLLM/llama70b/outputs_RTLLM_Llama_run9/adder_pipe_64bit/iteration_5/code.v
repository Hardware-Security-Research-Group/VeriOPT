// Step 1: Define the module and its ports
// Fix: Define parameters DATA_WIDTH and STG_WIDTH
module adder_pipe_64bit #(
    parameter DATA_WIDTH = 64,
    parameter STG_WIDTH = 16
)(
    input clk,
    input rst_n,
    input i_en,
    input [DATA_WIDTH-1:0] adda,
    input [DATA_WIDTH-1:0] addb,
    output reg [DATA_WIDTH:0] result,
    output reg o_en
);

// Step 2: Define the internal registers and signals
reg [DATA_WIDTH-1:0] adda_reg, addb_reg;
// Fix: Change the width of sum_reg and carry_reg to match the DATA_WIDTH parameter
reg [DATA_WIDTH-1:0] sum_reg [(DATA_WIDTH/16)-1:0]; // pipeline stages
reg [DATA_WIDTH-1:0] carry_reg [(DATA_WIDTH/16)-1:0];
reg i_en_reg, i_en_reg2, i_en_reg3;
reg [DATA_WIDTH:0] temp_result;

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
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        temp_result <= 'd0;
    end else if (i_en_reg3) begin
        temp_result <= {carry_reg[3], sum_reg[3]};
    end
end
assign result = temp_result;

endmodule