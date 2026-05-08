module pipelined_rca_32bit(
    input clk,
    input rst,
    input [31:0] A,
    input [31:0] B,
    input cin,
    output reg [31:0] sum,
    output reg cout
);

    // Parameters for pipeline stages
    parameter WIDTH_PER_STAGE = 8;
    parameter NUM_STAGES = 4;

    // Registers for intermediate sums and carries
    reg [WIDTH_PER_STAGE-1:0] sum_stage [NUM_STAGES-1:0];
    reg carry_stage [NUM_STAGES-1:0];

    // Pipeline registers for sums and carries
    reg [WIDTH_PER_STAGE-1:0] sum_pipe [NUM_STAGES-1:0];
    reg carry_pipe [NUM_STAGES-1:0];

    // Fix 1: Ensure Correct Propagation of Intermediate Results
    // Stage 0 - Initial Addition
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            sum_stage[0] <= 0;
            carry_stage[0] <= 0;
        end else begin
            {carry_stage[0], sum_stage[0]} <= A[7:0] + B[7:0] + cin;
        end
    end

    // Pipeline Register 1
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            sum_pipe[0] <= 0;
            carry_pipe[0] <= 0;
        end else begin
            sum_pipe[0] <= sum_stage[0];
            carry_pipe[0] <= carry_stage[0];
        end
    end

    // Stage 1 - Addition with Carry Propagation
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            sum_stage[1] <= 0;
            carry_stage[1] <= 0;
        end else begin
            {carry_stage[1], sum_stage[1]} <= A[15:8] + B[15:8] + carry_pipe[0];
        end
    end

    // Pipeline Register 2
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            sum_pipe[1] <= 0;
            carry_pipe[1] <= 0;
        end else begin
            sum_pipe[1] <= sum_stage[1];
            carry_pipe[1] <= carry_stage[1];
        end
    end

    // Stage 2 - Addition with Carry Propagation
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            sum_stage[2] <= 0;
            carry_stage[2] <= 0;
        end else begin
            {carry_stage[2], sum_stage[2]} <= A[23:16] + B[23:16] + carry_pipe[1];
        end
    end

    // Pipeline Register 3
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            sum_pipe[2] <= 0;
            carry_pipe[2] <= 0;
        end else begin
            sum_pipe[2] <= sum_stage[2];
            carry_pipe[2] <= carry_stage[2];
        end
    end

    // Stage 3 - Final Addition and Carry-out
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            sum_stage[3] <= 0;
            carry_stage[3] <= 0;
        end else begin
            {carry_stage[3], sum_stage[3]} <= A[31:24] + B[31:24] + carry_pipe[2];
        end
    end

    // Output Assignment: Ensure Correct Concatenation of Intermediate Results
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            sum <= 0;
            cout <= 0;
        end else begin
            sum <= {sum_stage[3], sum_stage[2], sum_stage[1], sum_stage[0]};
            cout <= carry_stage[3];
        end
    end

endmodule