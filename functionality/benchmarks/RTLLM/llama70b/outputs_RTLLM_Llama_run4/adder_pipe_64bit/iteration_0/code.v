// Module declaration (step 1)
module adder_pipe_64bit(
    input clk,
    input rst_n,
    input i_en,
    input [63:0] adda,
    input [63:0] addb,
    output reg [64:0] result,
    output reg o_en
);

// Register declaration (step 2)
reg [63:0] adda_reg;
reg [63:0] addb_reg;
reg [64:0] result_reg;
reg [63:0] carry_reg;
reg i_en_reg;
reg o_en_reg;

// Input synchronization (step 3)
always @(posedge clk or negedge rst_n) begin
    // Step 3: Synchronize the input enable signal i_en with the clock clk and reset rst_n signals
    if (!rst_n) begin
        i_en_reg <= 1'b0;
    end else begin
        i_en_reg <= i_en;
    end
end

// Ripple carry adder implementation (step 4)
always @(posedge clk or negedge rst_n) begin
    // Step 4: Implement the 64-bit ripple carry adder using the synchronized input operands
    if (!rst_n) begin
        adda_reg <= 64'd0;
        addb_reg <= 64'd0;
    end else if (i_en_reg) begin
        adda_reg <= adda;
        addb_reg <= addb;
    end
end

// Pipeline stage implementation (step 5)
always @(posedge clk or negedge rst_n) begin
    // Step 5: Implement the pipeline stages by registering the intermediate results and carry signals at each stage
    if (!rst_n) begin
        result_reg <= 65'd0;
        carry_reg <= 64'd0;
    end else begin
        result_reg <= adda_reg + addb_reg;
        carry_reg <= 64'd0;
        for (int i = 0; i < 64; i++) begin
            if (adda_reg[i] + addb_reg[i] + carry_reg[i] >= 2) begin
                carry_reg[i+1] <= 1'b1;
            end else begin
                carry_reg[i+1] <= 1'b0;
            end
        end
    end
end

// Output enable signal generation (step 6)
always @(posedge clk or negedge rst_n) begin
    // Step 6: Generate the output enable signal o_en based on the pipeline stages and synchronize it with the clock clk and reset rst_n signals
    if (!rst_n) begin
        o_en_reg <= 1'b0;
    end else if (i_en_reg) begin
        o_en_reg <= 1'b1;
    end else begin
        o_en_reg <= 1'b0;
    end
end

// Result generation (step 7)
always @(posedge clk or negedge rst_n) begin
    // Step 7: Generate the final result by combining the intermediate results from the pipeline stages
    if (!rst_n) begin
        result <= 65'd0;
    end else if (o_en_reg) begin
        result <= result_reg;
    end
end

// Output assignment (step 8)
always @(posedge clk or negedge rst_n) begin
    // Step 8: Assign the final result to the result output port and the output enable signal to the o_en output port
    if (!rst_n) begin
        o_en <= 1'b0;
    end else begin
        o_en <= o_en_reg;
    end
end

endmodule