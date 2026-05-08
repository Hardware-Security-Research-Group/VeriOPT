module dadda_mult #(
    parameter WIDTH = 16,   // Operand bit width
    parameter PIPELINED = 1 // Enable pipelined reduction stages
)(
    input clk,              // Clock signal
    input rst,              // Active-high reset
    input [WIDTH-1:0] a,    // Operand A
    input [WIDTH-1:0] b,    // Operand B
    input valid_in,         // Input valid signal
    output reg [2*WIDTH-1:0] product, // Final product of A × B
    output reg valid_out,   // Output valid signal
    output reg done         // Optional signal for pipeline completion
);

    // Internal signals
    reg [WIDTH-1:0] pp[0:WIDTH-1];   // Partial products
    reg [2*WIDTH-1:0] sum[0:WIDTH]; // Intermediate sums
    reg [2*WIDTH-1:0] carry[0:WIDTH]; // Intermediate carries
    reg [2*WIDTH-1:0] pipeline_reg[0:3]; // Pipeline registers for each stage
    reg [2*WIDTH-1:0] final_sum;

    integer i, j;

    // Partial Product Generation
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < WIDTH; i = i + 1) begin
                pp[i] <= 0;
            end
        end else if (valid_in) begin
            for (i = 0; i < WIDTH; i = i + 1) begin
                for (j = 0; j < WIDTH; j = j + 1) begin
                    pp[i][j] <= a[j] & b[i]; // Generate partial products
                end
            end
        end
    end

    // Dadda Reduction Stages
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i <= WIDTH; i = i + 1) begin
                sum[i] <= 0;
                carry[i] <= 0;
            end
            valid_out <= 0;
            done <= 0;
            for (i = 0; i < 4; i = i + 1) begin
                pipeline_reg[i] <= 0;
            end
        end else if (valid_in) begin
            // Reduction stage 1
            {carry[0], sum[0]} <= pp[0] + pp[1] + pp[2];
            pipeline_reg[0] <= sum[0] + carry[0];

            // Reduction stage 2
            {carry[1], sum[1]} <= pipeline_reg[0] + pp[3] + pp[4];
            pipeline_reg[1] <= sum[1] + carry[1];

            // Reduction stage 3
            {carry[2], sum[2]} <= pipeline_reg[1] + pp[5] + pp[6];
            pipeline_reg[2] <= sum[2] + carry[2];

            // Reduction stage 4
            {carry[3], sum[3]} <= pipeline_reg[2] + pp[7] + pp[8];
            pipeline_reg[3] <= sum[3] + carry[3];

            // Final reduction to two rows
            final_sum <= pipeline_reg[3] + pp[9];

            // Indicate the result is ready in the pipeline
            valid_out <= 1;
            done <= 1;
        end else begin
            valid_out <= 0;
            done <= 0;
        end
    end

    // Final Carry-Propagate Adder
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            product <= 0;
        end else if (valid_out) begin
            // Combine final two rows using a CPA
            product <= final_sum;
        end
    end

endmodule