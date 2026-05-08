module pipelined_cla_32bit(
    input clk,
    input rst,
    input [31:0] A,
    input [31:0] B,
    input cin,
    output reg [31:0] sum,
    output reg cout
);

// Parameters for stage width
parameter STAGE_WIDTH = 8;

// Registers for propagate, generate, carry, and sum for each stage
reg [STAGE_WIDTH-1:0] P[3:0], G[3:0], C[3:0];
reg [STAGE_WIDTH-1:0] sum_stage[3:0];
reg cout_stage[3:0];

// Pipeline registers to hold intermediate results
reg [31:0] A_reg[3:0], B_reg[3:0];
reg [3:0] carry_reg; // Carry registers for each stage

// Registers to delay outputs
reg [31:0] sum_reg[3:0];
reg cout_reg[3:0];

// Step 2: Stage 1 Implementation
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset all pipeline registers
        A_reg[0] <= 0;
        B_reg[0] <= 0;
        carry_reg[0] <= 0;
    end else begin
        // Load input operands into pipeline registers
        A_reg[0] <= A;
        B_reg[0] <= B;
        carry_reg[0] <= cin; // Correctly integrate initial carry-in
    end
end

always @(*) begin
    // Compute propagate and generate signals for bits [7:0]
    P[0] = A_reg[0][7:0] ^ B_reg[0][7:0];
    G[0] = A_reg[0][7:0] & B_reg[0][7:0];
    // Compute carry signals using carry lookahead logic
    C[0][0] = carry_reg[0];
    C[0][1] = G[0][0] | (P[0][0] & C[0][0]);
    C[0][2] = G[0][1] | (P[0][1] & C[0][1]);
    C[0][3] = G[0][2] | (P[0][2] & C[0][2]);
    C[0][4] = G[0][3] | (P[0][3] & C[0][3]);
    C[0][5] = G[0][4] | (P[0][4] & C[0][4]);
    C[0][6] = G[0][5] | (P[0][5] & C[0][5]);
    C[0][7] = G[0][6] | (P[0][6] & C[0][6]);
    // Compute the sum for Stage 1
    sum_stage[0] = P[0] ^ C[0];
end

// Step 3: Stage 2 Implementation
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset pipeline registers for Stage 2
        A_reg[1] <= 0;
        B_reg[1] <= 0;
        carry_reg[1] <= 0;
    end else begin
        // Load intermediate results into Stage 2 pipeline registers
        A_reg[1] <= A_reg[0];
        B_reg[1] <= B_reg[0];
        carry_reg[1] <= C[0][7]; // Correct carry propagation
    end
end

always @(*) begin
    // Compute propagate and generate signals for bits [15:8]
    P[1] = A_reg[1][15:8] ^ B_reg[1][15:8];
    G[1] = A_reg[1][15:8] & B_reg[1][15:8];
    // Compute carry signals using carry lookahead logic
    C[1][0] = carry_reg[1];
    C[1][1] = G[1][0] | (P[1][0] & C[1][0]);
    C[1][2] = G[1][1] | (P[1][1] & C[1][1]);
    C[1][3] = G[1][2] | (P[1][2] & C[1][2]);
    C[1][4] = G[1][3] | (P[1][3] & C[1][3]);
    C[1][5] = G[1][4] | (P[1][4] & C[1][4]);
    C[1][6] = G[1][5] | (P[1][5] & C[1][5]);
    C[1][7] = G[1][6] | (P[1][6] & C[1][6]);
    // Compute the sum for Stage 2
    sum_stage[1] = P[1] ^ C[1];
end

// Step 4: Stage 3 Implementation
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset pipeline registers for Stage 3
        A_reg[2] <= 0;
        B_reg[2] <= 0;
        carry_reg[2] <= 0;
    end else begin
        // Load intermediate results into Stage 3 pipeline registers
        A_reg[2] <= A_reg[1];
        B_reg[2] <= B_reg[1];
        carry_reg[2] <= C[1][7]; // Correct carry propagation
    end
end

always @(*) begin
    // Compute propagate and generate signals for bits [23:16]
    P[2] = A_reg[2][23:16] ^ B_reg[2][23:16];
    G[2] = A_reg[2][23:16] & B_reg[2][23:16];
    // Compute carry signals using carry lookahead logic
    C[2][0] = carry_reg[2];
    C[2][1] = G[2][0] | (P[2][0] & C[2][0]);
    C[2][2] = G[2][1] | (P[2][1] & C[2][1]);
    C[2][3] = G[2][2] | (P[2][2] & C[2][2]);
    C[2][4] = G[2][3] | (P[2][3] & C[2][3]);
    C[2][5] = G[2][4] | (P[2][4] & C[2][4]);
    C[2][6] = G[2][5] | (P[2][5] & C[2][5]);
    C[2][7] = G[2][6] | (P[2][6] & C[2][6]);
    // Compute the sum for Stage 3
    sum_stage[2] = P[2] ^ C[2];
end

// Step 5: Stage 4 Implementation
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset pipeline registers for Stage 4
        A_reg[3] <= 0;
        B_reg[3] <= 0;
        carry_reg[3] <= 0;
    end else begin
        // Load intermediate results into Stage 4 pipeline registers
        A_reg[3] <= A_reg[2];
        B_reg[3] <= B_reg[2];
        carry_reg[3] <= C[2][7]; // Correct carry propagation
    end
end

always @(*) begin
    // Compute propagate and generate signals for bits [31:24]
    P[3] = A_reg[3][31:24] ^ B_reg[3][31:24];
    G[3] = A_reg[3][31:24] & B_reg[3][31:24];
    // Compute carry signals using carry lookahead logic
    C[3][0] = carry_reg[3];
    C[3][1] = G[3][0] | (P[3][0] & C[3][0]);
    C[3][2] = G[3][1] | (P[3][1] & C[3][1]);
    C[3][3] = G[3][2] | (P[3][2] & C[3][2]);
    C[3][4] = G[3][3] | (P[3][3] & C[3][3]);
    C[3][5] = G[3][4] | (P[3][4] & C[3][4]);
    C[3][6] = G[3][5] | (P[3][5] & C[3][5]);
    C[3][7] = G[3][6] | (P[3][6] & C[3][6]);
    // Compute the sum for Stage 4
    sum_stage[3] = P[3] ^ C[3];
    // Determine the final carry-out
    cout_stage[3] = G[3][7] | (P[3][7] & C[3][7]);
end

// Step 6: Output Assignment and Pipeline Latency Fix
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset the final output sum and cout
        sum <= 0;
        cout <= 0;
        sum_reg[0] <= 0;
        sum_reg[1] <= 0;
        sum_reg[2] <= 0;
        sum_reg[3] <= 0;
        cout_reg[0] <= 0;
        cout_reg[1] <= 0;
        cout_reg[2] <= 0;
        cout_reg[3] <= 0;
    end else begin
        // Delay the final outputs by 4 clock cycles
        sum_reg[0] <= {sum_stage[3], sum_stage[2], sum_stage[1], sum_stage[0]};
        cout_reg[0] <= cout_stage[3];
        sum_reg[1] <= sum_reg[0];
        cout_reg[1] <= cout_reg[0];
        sum_reg[2] <= sum_reg[1];
        cout_reg[2] <= cout_reg[1];
        sum_reg[3] <= sum_reg[2];
        cout_reg[3] <= cout_reg[2];
        sum <= sum_reg[3];
        cout <= cout_reg[3];
    end
end

endmodule