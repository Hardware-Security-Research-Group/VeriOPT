module adder_pipe_64bit (
    input clk,
    input rst_n,
    input i_en,
    input [63:0] adda,
    input [63:0] addb,
    output reg [64:0] result,
    output reg o_en
);

    parameter WIDTH = 64;
    parameter NUM_STAGES = 65; // One stage per bit plus carry

    // Registers for pipeline stages
    reg [WIDTH-1:0] stage_adda [0:NUM_STAGES-1];
    reg [WIDTH-1:0] stage_addb [0:NUM_STAGES-1];
    reg [WIDTH:0] stage_sum [0:NUM_STAGES-1];
    reg stage_o_en [0:NUM_STAGES-1];

    // Step 1: Declare the module with input and output ports
    // (Already done in the module declaration above)

    // Step 2: Define registers and wires for pipeline stages
    // (Already declared above)

    // Step 3: Implement the logic for the ripple carry adder
    integer i;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Step 6: Implement reset logic
            for (i = 0; i < NUM_STAGES; i = i + 1) begin
                stage_adda[i] <= 0;
                stage_addb[i] <= 0;
                stage_sum[i] <= 0;
                stage_o_en[i] <= 0;
            end
            result <= 0;
            o_en <= 0;
        end else begin
            // Step 4: Implement the pipeline enable logic
            stage_o_en[0] <= i_en;
            for (i = 1; i < NUM_STAGES; i = i + 1) begin
                stage_o_en[i] <= stage_o_en[i-1];
            end

            // Propagate operands through pipeline
            stage_adda[0] <= adda;
            stage_addb[0] <= addb;
            for (i = 1; i < NUM_STAGES; i = i + 1) begin
                stage_adda[i] <= stage_adda[i-1];
                stage_addb[i] <= stage_addb[i-1];
            end

            // Perform addition in each stage
            stage_sum[0] <= {1'b0, stage_adda[0]} + {1'b0, stage_addb[0]};
            for (i = 1; i < NUM_STAGES; i = i + 1) begin
                stage_sum[i] <= {1'b0, stage_adda[i]} + {1'b0, stage_addb[i]} + stage_sum[i-1][WIDTH];
            end

            // Step 5: Implement the output logic
            result <= stage_sum[NUM_STAGES-1];
            o_en <= stage_o_en[NUM_STAGES-1];
        end
    end

endmodule