module adder_pipe_64bit (
    input clk,
    input rst_n,
    input i_en,
    input [63:0] adda,
    input [63:0] addb,
    output reg [64:0] result,
    output reg o_en
);

// Define the width of the adder and the number of pipeline stages
parameter WIDTH = 64;  // Fix: Ensure this matches the testbench's DATA_WIDTH
parameter PIPELINE_STAGES = 16;  // Fix: Ensure this matches the testbench's STG_WIDTH

// Declare registers for pipeline stages
reg [WIDTH-1:0] stage_adda [0:PIPELINE_STAGES-1]; // Registers for operand A
reg [WIDTH-1:0] stage_addb [0:PIPELINE_STAGES-1]; // Registers for operand B
reg [WIDTH-1:0] stage_sum [0:PIPELINE_STAGES-1];  // Registers for sum
reg stage_carry [0:PIPELINE_STAGES-1];            // Registers for carry
reg stage_enable [0:PIPELINE_STAGES-1];           // Registers for enable signal

integer i;

// Implementation Step 3: Reset Logic
always @(negedge rst_n) begin
    // Reset all pipeline registers to zero
    for (i = 0; i < PIPELINE_STAGES; i = i + 1) begin
        stage_adda[i] <= 0;
        stage_addb[i] <= 0;
        stage_sum[i] <= 0;
        stage_carry[i] <= 0;
        stage_enable[i] <= 0;
    end
    result <= 0;
    o_en <= 0;
end

// Implementation Step 4, 5, 6: Pipeline Logic
always @(posedge clk) begin
    if (i_en) begin
        // Step 4: Input Stage
        stage_adda[0] <= adda;
        stage_addb[0] <= addb;
        stage_carry[0] <= 0;
        stage_enable[0] <= 1;
    end else begin
        stage_enable[0] <= 0;
    end
    
    // Step 5: Pipeline Stages
    for (i = 1; i < PIPELINE_STAGES; i = i + 1) begin
        // Propagate operands and carry to next stage
        stage_adda[i] <= stage_adda[i-1];
        stage_addb[i] <= stage_addb[i-1];
        {stage_carry[i], stage_sum[i]} <= stage_adda[i-1] + stage_addb[i-1] + stage_carry[i-1];
        stage_enable[i] <= stage_enable[i-1];
    end

    // Step 6: Output Stage
    if (stage_enable[PIPELINE_STAGES-1]) begin
        {result[64], result[63:0]} <= stage_sum[PIPELINE_STAGES-1] + stage_carry[PIPELINE_STAGES-1];
        o_en <= 1;
    end else begin
        o_en <= 0;
    end
end

endmodule