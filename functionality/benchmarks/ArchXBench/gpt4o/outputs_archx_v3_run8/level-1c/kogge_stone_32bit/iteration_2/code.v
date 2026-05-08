module ksa_32bit (
    input  [31:0] A,
    input  [31:0] B,
    input         Cin,
    output [31:0] Sum,
    output        Cout
);

// Define Parameters
parameter N = 32;

// Declare Internal Signals
wire [N-1:0] G, P; // Initial Generate and Propagate
wire [N:0] C;      // Carry signals

// Step 1: Initial Generate and Propagate Calculation
genvar i;
generate
    for (i = 0; i < N; i = i + 1) begin
        assign G[i] = A[i] & B[i];   // Generate signal
        assign P[i] = A[i] ^ B[i];   // Propagate signal
    end
endgenerate

// Step 2: Prefix Tree Construction
// Declare stage signals
wire [N-1:0] G_stage [0:4];
wire [N-1:0] P_stage [0:4];

// Stage 0: Initial values
assign G_stage[0] = G;
assign P_stage[0] = P;

// Intermediate Stages: Using Black and Gray Cell Logic
generate
    // Fix: Use genvar for loop indices within generate blocks
    genvar j; 
    for (i = 1; i <= 4; i = i + 1) begin : stages
        for (j = 0; j < N; j = j + 1) begin : stage_gen
            if (j < (1 << i)) begin
                assign G_stage[i][j] = G_stage[i-1][j];
                assign P_stage[i][j] = P_stage[i-1][j];
            end else begin
                assign G_stage[i][j] = G_stage[i-1][j] | (P_stage[i-1][j] & G_stage[i-1][j-(1 << (i-1))]);
                assign P_stage[i][j] = P_stage[i-1][j] & P_stage[i-1][j-(1 << (i-1))];
            end
        end
    end
endgenerate

// Step 3: Final Carry and Sum Calculation
assign C[0] = Cin; // Initial carry-in

// Fix: Correct the final carry-out calculation for overflow
assign Cout = G_stage[4][N-1] | (P_stage[4][N-1] & C[N-1]);

generate
    for (i = 0; i < N; i = i + 1) begin
        assign C[i+1] = G_stage[4][i] | (P_stage[4][i] & C[i]);
        assign Sum[i] = P[i] ^ C[i];
    end
endgenerate

endmodule