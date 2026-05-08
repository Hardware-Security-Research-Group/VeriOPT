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
parameter NUM_STAGES = 4;

// Registers for holding pipeline data
reg [31:0] A_reg [NUM_STAGES-1:0];
reg [31:0] B_reg [NUM_STAGES-1:0];
reg [31:0] sum_reg [NUM_STAGES-1:0];
reg [3:0] carry_reg;
reg carry_in_reg;

// Intermediate registers
reg [3:0] carry_out;

// Step 1: Input Handling and Initialization
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Fix: Initialize all pipeline registers to zero on reset
        A_reg[0] <= 32'b0;
        B_reg[0] <= 32'b0;
        carry_in_reg <= 1'b0;
        sum_reg[0] <= 32'b0;
        carry_reg <= 4'b0;
    end else begin
        // Capture inputs into the first stage registers
        A_reg[0] <= A;
        B_reg[0] <= B;
        carry_in_reg <= cin;
    end
end

// Step 2: Pipeline Stage 1 (Bits 0-7)
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Fix: Initialize first stage sum and carry on reset
        sum_reg[0][7:0] <= 8'b0;
        carry_reg[0] <= 1'b0;
    end else begin
        // Compute partial sum for bits 0-7
        {carry_out[0], sum_reg[0][7:0]} <= A_reg[0][7:0] + B_reg[0][7:0] + carry_in_reg;
        // Store carry-out of stage 1
        carry_reg[0] <= carry_out[0];
    end
end

// Step 3: Pipeline Stage 2 (Bits 8-15)
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Fix: Initialize second stage registers on reset
        A_reg[1] <= 32'b0;
        B_reg[1] <= 32'b0;
        sum_reg[1][15:8] <= 8'b0;
        carry_reg[1] <= 1'b0;
    end else begin
        // Shift the pipeline registers
        A_reg[1] <= A_reg[0];
        B_reg[1] <= B_reg[0];
        
        // Compute partial sum for bits 8-15
        {carry_out[1], sum_reg[1][15:8]} <= A_reg[1][15:8] + B_reg[1][15:8] + carry_reg[0];
        // Store carry-out of stage 2
        carry_reg[1] <= carry_out[1];
    end
end

// Step 4: Pipeline Stage 3 (Bits 16-23)
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Fix: Initialize third stage registers on reset
        A_reg[2] <= 32'b0;
        B_reg[2] <= 32'b0;
        sum_reg[2][23:16] <= 8'b0;
        carry_reg[2] <= 1'b0;
    end else begin
        // Shift the pipeline registers
        A_reg[2] <= A_reg[1];
        B_reg[2] <= B_reg[1];
        
        // Compute partial sum for bits 16-23
        {carry_out[2], sum_reg[2][23:16]} <= A_reg[2][23:16] + B_reg[2][23:16] + carry_reg[1];
        // Store carry-out of stage 3
        carry_reg[2] <= carry_out[2];
    end
end

// Step 5: Pipeline Stage 4 (Bits 24-31)
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Fix: Initialize fourth stage registers on reset
        A_reg[3] <= 32'b0;
        B_reg[3] <= 32'b0;
        sum_reg[3][31:24] <= 8'b0;
        cout <= 1'b0;
    end else begin
        // Shift the pipeline registers
        A_reg[3] <= A_reg[2];
        B_reg[3] <= B_reg[2];
        
        // Compute partial sum for bits 24-31
        {carry_out[3], sum_reg[3][31:24]} <= A_reg[3][31:24] + B_reg[3][31:24] + carry_reg[2];
        // Store carry-out of stage 4
        cout <= carry_out[3];
    end
end

// Step 6: Output Assignment
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Fix: Initialize output sum on reset
        sum <= 32'b0;
    end else begin
        // Assign final sum to output
        sum <= sum_reg[3];
    end
end

endmodule