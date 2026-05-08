// Step 1: Module Declaration and Parameter Definition
module adder_pipe_64bit(
    input clk,
    input rst_n,
    input i_en,
    input [63:0] adda,
    input [63:0] addb,
    output [64:0] result,
    output reg o_en
);

// Step 2: Register Declaration
reg [63:0] adda_reg;
reg [63:0] addb_reg;
reg [63:0] sum_reg [7:0]; // 8 pipeline stages
reg [63:0] carry_reg [7:0]; // 8 pipeline stages
reg [7:0] stage_en; // enable signal for each pipeline stage
reg [7:0] stage_valid; // valid signal for each pipeline stage

// Step 3: Pipeline Stage Implementation
// Implement the first pipeline stage to store the input operands adda and addb
always @(posedge clk or negedge rst_n) begin
    if (~rst_n) begin
        adda_reg <= 64'd0;
        addb_reg <= 64'd0;
        stage_en[0] <= 1'b0;
        stage_valid[0] <= 1'b0;
    end else if (i_en) begin
        adda_reg <= adda;
        addb_reg <= addb;
        stage_en[0] <= 1'b1;
        stage_valid[0] <= 1'b0;
    end else begin
        adda_reg <= adda_reg;
        addb_reg <= addb_reg;
        stage_en[0] <= stage_en[0];
        stage_valid[0] <= stage_valid[0];
    end
end

// Implement subsequent pipeline stages to calculate the sum values and carry signals
genvar i;
generate
    for (i = 1; i < 8; i++) begin
        always @(posedge clk or negedge rst_n) begin
            if (~rst_n) begin
                sum_reg[i] <= 64'd0;
                carry_reg[i] <= 64'd0;
                stage_en[i] <= 1'b0;
                stage_valid[i] <= 1'b0;
            end else if (stage_en[i-1]) begin
                sum_reg[i] <= sum_reg[i-1] + adda_reg + addb_reg;
                carry_reg[i] <= (sum_reg[i-1] + adda_reg + addb_reg) >> 64;
                stage_en[i] <= 1'b1;
                stage_valid[i] <= 1'b0;
            end else begin
                sum_reg[i] <= sum_reg[i];
                carry_reg[i] <= carry_reg[i];
                stage_en[i] <= stage_en[i];
                stage_valid[i] <= stage_valid[i];
            end
        end
    end
endgenerate

// Step 4: Carry Signal Calculation
// Calculate the carry signals for each pipeline stage
always @(posedge clk or negedge rst_n) begin
    if (~rst_n) begin
        carry_reg[0] <= 64'd0;
    end else if (stage_en[0]) begin
        carry_reg[0] <= (adda_reg + addb_reg) >> 64;
    end else begin
        carry_reg[0] <= carry_reg[0];
    end
end

// Step 5: Output Enable Signal Update
// Update the output enable signal o_en based on the pipeline stages
always @(posedge clk or negedge rst_n) begin
    if (~rst_n) begin
        o_en <= 1'b0;
    end else if (stage_en[7]) begin
        o_en <= 1'b1;
    end else begin
        o_en <= o_en;
    end
end

// Step 6: Output Port Assignment
// Assign the calculated sum values and carry signals to the output port
assign result = {carry_reg[7], sum_reg[7]};

endmodule