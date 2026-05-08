module adder_pipe_64bit (
    input wire clk,
    input wire rst_n,
    input wire i_en,
    input wire [63:0] adda,
    input wire [63:0] addb,
    output reg [64:0] result,
    output reg o_en
);

    // Parameters for the adder width and pipeline stages
    parameter DATA_WIDTH = 64;
    parameter STG_WIDTH = 16; // Ensure consistency with the testbench

    // Registers for pipeline stages
    reg [DATA_WIDTH:0] sum_stage [0:STG_WIDTH-1];  // Holds sum for each stage
    reg [STG_WIDTH-1:0] ena_pipe;                  // Holds enable signal for each stage

    // Process pipeline stages
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset condition: Initialize all registers to zero
            integer i;  // Fix: Declare loop variable inside the block
            for (i = 0; i < STG_WIDTH; i = i + 1) begin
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
            integer j;  // Fix: Declare loop variable inside the block
            for (j = 1; j < STG_WIDTH; j = j + 1) begin
                if (ena_pipe[j-1]) begin
                    // Transfer sum and enable signal to next stage
                    sum_stage[j] <= sum_stage[j-1];
                    ena_pipe[j] <= 1;
                end else begin
                    ena_pipe[j] <= 0;
                end
            end

            // Final Stage: Update output result and enable signal
            if (ena_pipe[STG_WIDTH-1]) begin
                result <= sum_stage[STG_WIDTH-1];
                o_en <= 1;
            end else begin
                o_en <= 0;
            end
        end
    end

endmodule