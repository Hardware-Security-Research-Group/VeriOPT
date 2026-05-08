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

    // Registers for pipeline stages
    reg [31:0] A_reg[0:NUM_STAGES-1], B_reg[0:NUM_STAGES-1];
    reg cin_reg[0:NUM_STAGES-1];
    reg [31:0] sum_stage[0:NUM_STAGES-1];
    reg cout_stage[0:NUM_STAGES-1];

    // Wires for propagate, generate, and carry signals
    wire [31:0] P, G;
    wire [NUM_STAGES:0] carry;

    // Step 2: Input and Pipeline Registers
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset all pipeline registers
            A_reg[0] <= 32'b0;
            B_reg[0] <= 32'b0;
            cin_reg[0] <= 1'b0;
        end else begin
            // Load inputs into the first stage
            A_reg[0] <= A;
            B_reg[0] <= B;
            cin_reg[0] <= cin;
        end
    end

    // Step 3: Propagate and Generate Logic
    genvar i;
    generate
        for (i = 0; i < 32; i = i + 1) begin : pg_logic
            assign P[i] = A[i] ^ B[i];  // Propagate
            assign G[i] = A[i] & B[i];  // Generate
        end
    endgenerate

    // Step 4: Correct Carry Lookahead Logic
    // Compute the carry for each stage
    assign carry[0] = cin;
    generate
        for (i = 0; i < NUM_STAGES; i = i + 1) begin : carry_logic
            assign carry[i+1] = (i == 0) ? 
                                (G[(i+1)*STAGE_WIDTH-1] | (P[(i+1)*STAGE_WIDTH-1] & carry[i])) :
                                (G[(i+1)*STAGE_WIDTH-1] | (P[(i+1)*STAGE_WIDTH-1] & carry[i]) | 
                                (G[(i*STAGE_WIDTH)+STAGE_WIDTH-2: i*STAGE_WIDTH] & P[(i*STAGE_WIDTH)+STAGE_WIDTH-2: i*STAGE_WIDTH]));
        end
    endgenerate

    // Step 5: Partial Sum Computation
    generate
        for (i = 0; i < NUM_STAGES; i = i + 1) begin : sum_stage_logic
            always @(posedge clk or posedge rst) begin
                if (rst) begin
                    sum_stage[i] <= 8'b0;  // Ensure correct width reset
                end else begin
                    sum_stage[i] <= P[(i+1)*STAGE_WIDTH-1 -: STAGE_WIDTH] ^ {STAGE_WIDTH{carry[i]}};
                end
            end
        end
    endgenerate

    // Step 6: Pipeline Registers Between Stages
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset intermediate registers
            A_reg[1] <= 32'b0; A_reg[2] <= 32'b0; A_reg[3] <= 32'b0;
            B_reg[1] <= 32'b0; B_reg[2] <= 32'b0; B_reg[3] <= 32'b0;
            cin_reg[1] <= 1'b0; cin_reg[2] <= 1'b0; cin_reg[3] <= 1'b0;
            cout_stage[0] <= 1'b0; cout_stage[1] <= 1'b0; cout_stage[2] <= 1'b0; cout_stage[3] <= 1'b0;
        end else begin
            // Shift pipeline registers
            A_reg[1] <= A_reg[0]; A_reg[2] <= A_reg[1]; A_reg[3] <= A_reg[2];
            B_reg[1] <= B_reg[0]; B_reg[2] <= B_reg[1]; B_reg[3] <= B_reg[2];
            cin_reg[1] <= cin_reg[0]; cin_reg[2] <= cin_reg[1]; cin_reg[3] <= cin_reg[2];
            cout_stage[0] <= carry[1]; cout_stage[1] <= carry[2]; cout_stage[2] <= carry[3]; cout_stage[3] <= carry[4];
        end
    end

    // Step 7: Final Sum and Carry-out
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            sum <= 32'b0;
            cout <= 1'b0;
        end else begin
            // Correctly aggregate the sum from all stages
            sum <= {sum_stage[3], sum_stage[2], sum_stage[1], sum_stage[0]};
            // Assign the final carry-out
            cout <= cout_stage[3];
        end
    end

endmodule