// Implementing a 32-bit Pipelined CLA Adder with 4 Stages

module pipelined_cla_32bit(
    input clk,
    input rst,
    input [31:0] A,
    input [31:0] B,
    input cin,
    output reg [31:0] sum,
    output reg cout
);

// Parameters
parameter STAGE_WIDTH = 8;
parameter NUM_STAGES = 4;

// Internal registers and wires for pipeline stages
reg [31:0] A_reg [0:NUM_STAGES];
reg [31:0] B_reg [0:NUM_STAGES];
reg [NUM_STAGES:0] C_reg;
wire [STAGE_WIDTH-1:0] G [0:NUM_STAGES-1];
wire [STAGE_WIDTH-1:0] P [0:NUM_STAGES-1];
reg [31:0] sum_stage [0:NUM_STAGES-1];

// Fix: Properly initialize pipeline registers and carry registers
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        A_reg[0] <= 32'b0;
        B_reg[0] <= 32'b0;
        C_reg <= 0;
    end else begin
        // Update registers with input values
        A_reg[0] <= A;
        B_reg[0] <= B;
        C_reg[0] <= cin;
    end
end

// Fix: Implement pipeline stage logic correctly
genvar i;
generate
    for (i = 0; i < NUM_STAGES; i = i + 1) begin : stage_logic
        // Calculate generate and propagate signals
        assign G[i] = A_reg[i][(i+1)*STAGE_WIDTH-1:i*STAGE_WIDTH] & B_reg[i][(i+1)*STAGE_WIDTH-1:i*STAGE_WIDTH];
        assign P[i] = A_reg[i][(i+1)*STAGE_WIDTH-1:i*STAGE_WIDTH] | B_reg[i][(i+1)*STAGE_WIDTH-1:i*STAGE_WIDTH];
        
        // Compute partial sum
        always @(posedge clk or negedge rst) begin
            if (!rst) begin
                sum_stage[i] <= 0;
            end else begin
                // Fix: Correct partial sum computation using carry-in
                sum_stage[i] <= A_reg[i][(i+1)*STAGE_WIDTH-1:i*STAGE_WIDTH] ^
                                B_reg[i][(i+1)*STAGE_WIDTH-1:i*STAGE_WIDTH] ^
                                C_reg[i];
            end
        end
        
        // Propagate carry-out
        always @(posedge clk or negedge rst) begin
            if (!rst) begin
                C_reg[i+1] <= 0;
            end else begin
                // Fix: Correct carry propagation logic
                C_reg[i+1] <= G[i] | (P[i] & C_reg[i]);
            end
        end
        
        // Update pipeline registers for next stage
        always @(posedge clk or negedge rst) begin
            if (!rst) begin
                A_reg[i+1] <= 0;
                B_reg[i+1] <= 0;
            end else begin
                A_reg[i+1] <= A_reg[i];
                B_reg[i+1] <= B_reg[i];
            end
        end
    end
endgenerate

// Fix: Accumulate results and assign outputs correctly
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        sum <= 0;
        cout <= 0;
    end else begin
        // Combine partial sums for final result
        sum <= {sum_stage[3], sum_stage[2], sum_stage[1], sum_stage[0]};
        // Assign the final carry-out
        cout <= C_reg[NUM_STAGES];
    end
end

endmodule