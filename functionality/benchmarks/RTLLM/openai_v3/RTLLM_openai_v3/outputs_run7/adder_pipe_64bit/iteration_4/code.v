module adder_pipe_64bit #(
    parameter DATA_WIDTH = 64,  // Fix: Added parameter for data width
    parameter STG_WIDTH = 16    // Fix: Adjusted parameter for pipeline stages to match testbench
) (
    input clk,
    input rst_n,
    input i_en,
    input [DATA_WIDTH-1:0] adda,
    input [DATA_WIDTH-1:0] addb,
    output reg [DATA_WIDTH:0] result,
    output reg o_en
);

    // Register arrays to accommodate 16 pipeline stages
    reg [DATA_WIDTH-1:0] adda_regs[STG_WIDTH-1:0];
    reg [DATA_WIDTH-1:0] addb_regs[STG_WIDTH-1:0];
    reg [DATA_WIDTH:0] sum_stages[STG_WIDTH-1:0];
    reg en_stages[STG_WIDTH-1:0];

    integer i;

    // Initialize pipeline stages
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            for (i = 0; i < STG_WIDTH; i = i + 1) begin
                adda_regs[i] <= {DATA_WIDTH{1'b0}};
                addb_regs[i] <= {DATA_WIDTH{1'b0}};
                sum_stages[i] <= {(DATA_WIDTH+1){1'b0}};
                en_stages[i] <= 1'b0;
            end
        end else begin
            // Stage 0: Capture inputs
            if (i_en) begin
                adda_regs[0] <= adda;
                addb_regs[0] <= addb;
                {sum_stages[0][DATA_WIDTH], sum_stages[0][DATA_WIDTH-1:0]} <= adda + addb;
                en_stages[0] <= i_en;
            end

            // Propagate through pipeline
            for (i = 1; i < STG_WIDTH; i = i + 1) begin
                adda_regs[i] <= adda_regs[i-1];
                addb_regs[i] <= addb_regs[i-1];
                {sum_stages[i][DATA_WIDTH], sum_stages[i][DATA_WIDTH-1:0]} <= sum_stages[i-1];
                en_stages[i] <= en_stages[i-1];
            end
        end
    end

    // Final stage output
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            result <= {(DATA_WIDTH+1){1'b0}};
            o_en <= 1'b0;
        end else begin
            result <= sum_stages[STG_WIDTH-1];
            o_en <= en_stages[STG_WIDTH-1];
        end
    end

endmodule