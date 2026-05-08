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
    parameter WIDTH = 32;
    parameter NUM_STAGES = 4;
    parameter STAGE_WIDTH = WIDTH / NUM_STAGES;

    // Internal signals
    reg [STAGE_WIDTH-1:0] P [NUM_STAGES-1:0];
    reg [STAGE_WIDTH-1:0] G [NUM_STAGES-1:0];
    reg [STAGE_WIDTH:0] C [NUM_STAGES:0]; // Carry signals for stages
    reg [STAGE_WIDTH-1:0] partial_sum [NUM_STAGES-1:0];
    
    reg [WIDTH-1:0] sum_pipeline [NUM_STAGES-1:0]; // Pipeline registers for sum
    reg carry_pipeline [NUM_STAGES:0]; // Pipeline register for carry across stages

    // Step 2: Propagate and Generate Logic
    // Calculate propagate and generate signals for each stage
    always @(*) begin
        integer i;
        for (i = 0; i < NUM_STAGES; i = i + 1) begin
            P[i] = A[i*STAGE_WIDTH +: STAGE_WIDTH] ^ B[i*STAGE_WIDTH +: STAGE_WIDTH];
            G[i] = A[i*STAGE_WIDTH +: STAGE_WIDTH] & B[i*STAGE_WIDTH +: STAGE_WIDTH];
        end
    end

    // Step 3: Carry Lookahead Logic
    // Corrected carry calculation for each stage
    always @(*) begin
        integer i, j;
        C[0] = {STAGE_WIDTH{1'b0}}; // Ensure correct initialization
        C[0][0] = cin; // Initial carry-in
        
        for (i = 0; i < NUM_STAGES; i = i + 1) begin
            C[i+1][0] = G[i][0] | (P[i][0] & C[i][0]); // Initial carry for each stage
            for (j = 1; j < STAGE_WIDTH; j = j + 1) begin
                C[i+1][j] = G[i][j] | (P[i][j] & C[i+1][j-1]); // Carry propagation within the stage
            end
        end
    end

    // Step 4: Pipeline Registers
    // Corrected the pipeline logic to store intermediate results
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            integer k;
            for (k = 0; k < NUM_STAGES; k = k + 1) begin
                sum_pipeline[k] <= 0;
                carry_pipeline[k] <= 0;
            end
            carry_pipeline[NUM_STAGES] <= 0; // Ensure final carry-out is reset
        end else begin
            integer i;
            for (i = 0; i < NUM_STAGES; i = i + 1) begin
                partial_sum[i] <= P[i] ^ C[i][STAGE_WIDTH-1:0]; // Partial sum
                if (i == 0) begin
                    sum_pipeline[i] <= {partial_sum[i], sum_pipeline[i][WIDTH-1:STAGE_WIDTH]};
                end else begin
                    sum_pipeline[i] <= {sum_pipeline[i-1][STAGE_WIDTH-1:0], partial_sum[i]};
                end
            end
            carry_pipeline[NUM_STAGES] <= C[NUM_STAGES][STAGE_WIDTH-1]; // Store final carry-out
        end
    end

    // Step 5: Sum and Carry-out Computation
    // Corrected the final sum and carry-out logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            sum <= 0;
            cout <= 0;
        end else begin
            sum <= sum_pipeline[NUM_STAGES-1];
            cout <= carry_pipeline[NUM_STAGES]; // Final carry-out
        end
    end

endmodule