module adder_pipe_64bit (
    input wire clk,
    input wire rst_n,
    input wire i_en,
    input wire [63:0] adda,
    input wire [63:0] addb,
    output reg [64:0] result,
    output reg o_en
);

    // Parameter for the adder width
    parameter WIDTH = 64;

    // Number of pipeline stages
    parameter PIPELINE_STAGES = 4;

    // Registers for pipeline stages
    reg [WIDTH:0] sum_stage [0:PIPELINE_STAGES-1];  // Holds sum for each stage
    reg [PIPELINE_STAGES-1:0] ena_pipe;             // Holds enable signal for each stage

    // Step 4: Pipeline Logic
    // Process pipeline stages
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset condition: Initialize all registers to zero
            integer i;
            for (i = 0; i < PIPELINE_STAGES; i = i + 1) begin
                sum_stage[i] <= 0;
                ena_pipe[i] <= 0;
            end
            o_en <= 0;
            result <= 0;
        end else begin
            // Stage 1: Handle the initial input and enable signal
            if (i_en) begin
                // Perform addition and store result in first stage
                {sum_stage[0]} <= {1'b0, adda} + {1'b0, addb};
                ena_pipe[0] <= 1;
            end else begin
                ena_pipe[0] <= 0;
            end

            // Intermediate Pipeline Stages
            integer j;
            for (j = 1; j < PIPELINE_STAGES; j = j + 1) begin
                if (ena_pipe[j-1]) begin
                    // Transfer sum and enable signal to next stage
                    sum_stage[j] <= sum_stage[j-1];
                    ena_pipe[j] <= 1;
                end else begin
                    ena_pipe[j] <= 0;
                end
            end

            // Final Stage: Update output result and enable signal
            if (ena_pipe[PIPELINE_STAGES-1]) begin
                result <= sum_stage[PIPELINE_STAGES-1];
                o_en <= 1;
            end else begin
                o_en <= 0;
            end
        end
    end

endmodule