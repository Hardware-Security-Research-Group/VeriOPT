module pipelined_rca_32bit(
    input clk,
    input rst,
    input [31:0] A,
    input [31:0] B,
    input cin,
    output reg [31:0] sum,
    output reg cout
);

    // Parameter Definition
    parameter WIDTH = 8; // Bit width for each stage
    parameter STAGES = 4; // Number of pipeline stages

    // Internal Registers and Wires
    reg [WIDTH-1:0] stage_sum[STAGES-1:0];
    reg stage_carry[STAGES:0]; // Include initial carry-in
    wire [WIDTH-1:0] stage_A[STAGES-1:0];
    wire [WIDTH-1:0] stage_B[STAGES-1:0];

    // Assign input segments to stage wires
    assign stage_A[0] = A[7:0];
    assign stage_B[0] = B[7:0];
    assign stage_A[1] = A[15:8];
    assign stage_B[1] = B[15:8];
    assign stage_A[2] = A[23:16];
    assign stage_B[2] = B[23:16];
    assign stage_A[3] = A[31:24];
    assign stage_B[3] = B[31:24];

    // Carry Propagation and Synchronization
    integer i;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset all pipeline registers
            for (i = 0; i < STAGES; i = i + 1) begin
                stage_sum[i] <= 0;
                stage_carry[i] <= 0;
            end
            stage_carry[0] <= 0; // Initialize the initial carry-in
        end else begin
            // Initialize carry-in for the first stage
            stage_carry[0] <= cin;

            // Perform pipelined addition with carry computation
            for (i = 0; i < STAGES; i = i + 1) begin
                {stage_carry[i+1], stage_sum[i]} <= stage_A[i] + stage_B[i] + stage_carry[i];
            end
        end
    end

    // Output Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            sum <= 0;
            cout <= 0;
        end else begin
            // Combine all stage sums to form the final 32-bit sum
            sum <= {stage_sum[3], stage_sum[2], stage_sum[1], stage_sum[0]};
            // Assign final carry-out
            cout <= stage_carry[STAGES];
        end
    end

endmodule