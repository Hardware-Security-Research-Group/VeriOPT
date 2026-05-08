module adder_pipe_64bit #(
    parameter DATA_WIDTH = 64  // Renamed parameter to match testbench
)(
    input clk,
    input rst_n,
    input i_en,
    input [DATA_WIDTH-1:0] adda,
    input [DATA_WIDTH-1:0] addb,
    output reg [DATA_WIDTH:0] result,
    output reg o_en
);

    // Step 1: Define internal registers for pipeline stages
    reg [DATA_WIDTH-1:0] pipe_adda [1:0]; // Pipeline stages for operand A
    reg [DATA_WIDTH-1:0] pipe_addb [1:0]; // Pipeline stages for operand B
    reg [DATA_WIDTH:0] sum_pipe [1:0];    // Pipeline stages for sum
    reg [1:0] en_pipe;                    // Pipeline stages for enable signal

    // Step 3: Initialize pipeline registers on reset
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Initialize all pipeline registers and output signals
            pipe_adda[0] <= {DATA_WIDTH{1'b0}};
            pipe_adda[1] <= {DATA_WIDTH{1'b0}};
            pipe_addb[0] <= {DATA_WIDTH{1'b0}};
            pipe_addb[1] <= {DATA_WIDTH{1'b0}};
            sum_pipe[0] <= {(DATA_WIDTH+1){1'b0}};
            sum_pipe[1] <= {(DATA_WIDTH+1){1'b0}};
            en_pipe <= 2'b0;
            result <= {(DATA_WIDTH+1){1'b0}};
            o_en <= 1'b0;
        end else begin
            // Step 4: Pipeline stages for ripple carry addition
            if (i_en) begin
                // First stage: Load inputs and compute initial sum
                pipe_adda[0] <= adda;
                pipe_addb[0] <= addb;
                sum_pipe[0] <= {1'b0, adda} + {1'b0, addb};
                en_pipe[0] <= 1'b1;
            end else begin
                en_pipe[0] <= 1'b0;
            end

            // Second stage: Pass the values to the next pipeline stage
            pipe_adda[1] <= pipe_adda[0];
            pipe_addb[1] <= pipe_addb[0];
            sum_pipe[1] <= sum_pipe[0];
            en_pipe[1] <= en_pipe[0];

            // Step 5: Update output enable signal
            o_en <= en_pipe[1];

            // Step 6: Assign final result to the output
            result <= sum_pipe[1];
        end
    end
endmodule