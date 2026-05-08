// Step 1: Define the module and its ports
module adder_pipe_64bit(
    input clk,
    input rst_n,
    input i_en,
    input [63:0] adda,
    input [63:0] addb,
    output [64:0] result,
    output o_en
);

// Step 2: Define the pipeline stages
parameter STAGES = 64;

// Step 3: Define the registers to store the intermediate results
reg [63:0] stage_reg [0:STAGES-1];
reg [63:0] carry_reg [0:STAGES-1];

// Step 4: Define the output enable signal
reg o_en_reg;

// Step 5: Define the synchronization register for input enable signal
reg i_en_reg;

// Step 6: Implement the addition logic
// Implement the pipeline stages
always @(posedge clk or negedge rst_n) begin
    // Step 7: Reset the pipeline registers
    if (!rst_n) begin
        for (int i = 0; i < STAGES; i++) begin
            stage_reg[i] <= 0;
            carry_reg[i] <= 0;
        end
        o_en_reg <= 0;
        i_en_reg <= 0;
    end else begin
        // Step 8: Synchronize the input enable signal
        i_en_reg <= i_en;

        // Step 9: Implement the pipeline stages
        for (int i = 0; i < STAGES; i++) begin
            if (i == 0) begin
                // Step 10: First stage: add the input operands
                stage_reg[i] <= adda[i] + addb[i];
                carry_reg[i] <= (adda[i] & addb[i]) | (adda[i] & stage_reg[i]) | (addb[i] & stage_reg[i]);
            end else begin
                // Step 11: Subsequent stages: add the carry from previous stage
                stage_reg[i] <= stage_reg[i-1] + carry_reg[i-1];
                carry_reg[i] <= (stage_reg[i-1] & carry_reg[i-1]) | (stage_reg[i-1] & stage_reg[i]) | (carry_reg[i-1] & stage_reg[i]);
            end
        end

        // Step 12: Implement the output enable signal
        o_en_reg <= i_en_reg && (stage_reg[STAGES-1] != 0);
    end
end

// Step 13: Implement the output result
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        result <= 0;
    end else begin
        // Step 14: Implement the final output result
        result <= {carry_reg[STAGES-1], stage_reg[STAGES-1]};
    end
end

// Step 15: Assign the output signals
assign o_en = o_en_reg;

endmodule