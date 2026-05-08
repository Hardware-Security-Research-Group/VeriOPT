// Top-level module for pipelined Dadda Multiplier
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

    // Step 1: Declare internal signals
    reg [WIDTH-1:0] pp[0:WIDTH-1];   // Partial products
    reg [2*WIDTH-1:0] sum[0:WIDTH-1]; // Intermediate sums
    reg [2*WIDTH-1:0] carry[0:WIDTH-1]; // Intermediate carries
    reg [2*WIDTH-1:0] stage1_sum, stage1_carry;
    reg [2*WIDTH-1:0] stage2_sum, stage2_carry;
    reg [2*WIDTH-1:0] stage3_sum, stage3_carry;
    reg [2*WIDTH-1:0] final_sum;
    
    // Step 2: Partial Product Generation
    integer i, j;
    always @(*) begin
        for (i = 0; i < WIDTH; i = i + 1) begin
            for (j = 0; j < WIDTH; j = j + 1) begin
                pp[i][j] = a[j] & b[i]; // Generate partial products
            end
        end
    end

    // Step 3: Dadda Reduction Stages
    // Implementing Dadda's reduction strategy with CSAs
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < WIDTH; i = i + 1) begin
                sum[i] <= 0;
                carry[i] <= 0;
            end
            valid_out <= 0;
            done <= 0;
            stage1_sum <= 0;
            stage1_carry <= 0;
            stage2_sum <= 0;
            stage2_carry <= 0;
            stage3_sum <= 0;
            stage3_carry <= 0;
        end else if (valid_in) begin
            // Example reduction stage 1 (CSA)
            {stage1_carry, stage1_sum} <= pp[0] + pp[1] + pp[2];
            // Example reduction stage 2 (CSA)
            {stage2_carry, stage2_sum} <= stage1_sum + pp[3] + stage1_carry;
            // Example reduction stage 3 (CSA)
            {stage3_carry, stage3_sum} <= stage2_sum + pp[4] + stage2_carry;
            // Final reduction to two rows
            {carry[0], sum[0]} <= stage3_sum + stage3_carry + pp[5];
            // Indicate the result is ready in the pipeline
            valid_out <= 1;
            done <= 1;
        end else begin
            valid_out <= 0;
            done <= 0;
        end
    end

    // Step 4: Final Carry-Propagate Adder
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            final_sum <= 0;
        end else if (valid_out) begin
            // Combine final two rows using a CPA
            final_sum <= sum[0] + carry[0];
        end
    end

    // Step 5: Assign final product and control signals
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            product <= 0;
        end else if (valid_out) begin
            product <= final_sum;
        end
    end

endmodule