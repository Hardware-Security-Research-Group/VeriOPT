module pipelined_cla_32bit(
    input clk,
    input rst,
    input [31:0] A,
    input [31:0] B,
    input cin,
    output reg [31:0] sum,
    output reg cout
);

    // Parameters
    parameter STAGE_WIDTH = 8;

    // Registers for pipeline stages
    reg [31:0] A_reg[3:0], B_reg[3:0];
    reg cin_reg[3:0];
    reg [31:0] sum_stage[3:0];
    reg [3:0] cout_stage;

    // Wires for propagate and generate signals
    wire [31:0] P, G;
    wire [3:0] C;

    // Step 2: Input and Pipeline Registers
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset all pipeline registers
            A_reg[0] <= 0;
            B_reg[0] <= 0;
            cin_reg[0] <= 0;
        end else begin
            // Load inputs into the first stage
            A_reg[0] <= A;
            B_reg[0] <= B;
            cin_reg[0] <= cin;
        end
    end

    // Step 3: Propagate and Generate Logic
    genvar i;
    generate
        for (i = 0; i < 32; i = i + 1) begin : pg_logic
            assign P[i] = A[i] ^ B[i];  // Propagate
            assign G[i] = A[i] & B[i];  // Generate
        end
    endgenerate

    // Step 4: Carry Lookahead Logic
    assign C[0] = cin_reg[0];
    generate
        for (i = 1; i < 4; i = i + 1) begin : carry_logic
            assign C[i] = G[(i*STAGE_WIDTH)-1] | (P[(i*STAGE_WIDTH)-1] & C[i-1]);
        end
    endgenerate

    // Step 5: Partial Sum Computation
    generate
        for (i = 0; i < 4; i = i + 1) begin : sum_stage_logic
            always @(posedge clk or posedge rst) begin
                if (rst) begin
                    sum_stage[i] <= 0;
                end else begin
                    sum_stage[i] <= P[(i+1)*STAGE_WIDTH-1 -: STAGE_WIDTH] ^ {C[i], C[i], C[i], C[i], C[i], C[i], C[i], C[i]};
                end
            end
        end
    endgenerate

    // Step 6: Pipeline Registers Between Stages
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset intermediate registers
            A_reg[1] <= 0; A_reg[2] <= 0; A_reg[3] <= 0;
            B_reg[1] <= 0; B_reg[2] <= 0; B_reg[3] <= 0;
            cin_reg[1] <= 0; cin_reg[2] <= 0; cin_reg[3] <= 0;
            cout_stage[0] <= 0; cout_stage[1] <= 0; cout_stage[2] <= 0; cout_stage[3] <= 0;
        end else begin
            // Shift pipeline registers
            A_reg[1] <= A_reg[0]; A_reg[2] <= A_reg[1]; A_reg[3] <= A_reg[2];
            B_reg[1] <= B_reg[0]; B_reg[2] <= B_reg[1]; B_reg[3] <= B_reg[2];
            cin_reg[1] <= cin_reg[0]; cin_reg[2] <= cin_reg[1]; cin_reg[3] <= cin_reg[2];
            cout_stage[0] <= C[0]; cout_stage[1] <= C[1]; cout_stage[2] <= C[2]; cout_stage[3] <= C[3];
        end
    end

    // Step 7: Final Sum and Carry-out
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            sum <= 0;
            cout <= 0;
        end else begin
            // Fix: Correctly aggregate the sum from all stages
            sum <= {sum_stage[3][STAGE_WIDTH-1 -: STAGE_WIDTH], 
                    sum_stage[2][STAGE_WIDTH-1 -: STAGE_WIDTH], 
                    sum_stage[1][STAGE_WIDTH-1 -: STAGE_WIDTH], 
                    sum_stage[0][STAGE_WIDTH-1 -: STAGE_WIDTH]};
            // Fix: Assign the final carry-out
            cout <= cout_stage[3];
        end
    end

endmodule