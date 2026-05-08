// Define the module and its ports
module adder_pipe_64bit #(
  parameter WIDTH = 64, // Define the width of the input and output signals
  parameter STAGES = 64 // Define the number of pipeline stages
)(
  input clk,
  input rst_n,
  input i_en,
  input [WIDTH-1:0] adda,
  input [WIDTH-1:0] addb,
  output [WIDTH:0] result,
  output o_en
);

// Define the pipeline stages
reg [WIDTH-1:0] stage_reg [0:STAGES-1];
reg [WIDTH-1:0] carry_reg [0:STAGES-1];

// Define the output enable signal
reg o_en_reg;

// Define the synchronization register for input enable signal
reg i_en_reg;

// Implement the pipeline registers
always @(posedge clk or negedge rst_n) begin
  // Step 1: Reset the pipeline registers
  if (!rst_n) begin
    for (int i = 0; i < STAGES; i++) begin
      stage_reg[i] <= 0;
      carry_reg[i] <= 0;
    end
    o_en_reg <= 0;
    i_en_reg <= 0;
  end else begin
    // Step 2: Implement the addition logic for each pipeline stage
    for (int i = 0; i < STAGES; i++) begin
      if (i == 0) begin
        // Step 3: First stage: add the input operands
        stage_reg[i] <= adda[i] + addb[i];
        carry_reg[i] <= (adda[i] & addb[i]) | (adda[i] & stage_reg[i]) | (addb[i] & stage_reg[i]);
      end else begin
        // Step 4: Subsequent stages: add the carry from previous stage
        stage_reg[i] <= stage_reg[i-1] + carry_reg[i-1];
        carry_reg[i] <= (stage_reg[i-1] & carry_reg[i-1]) | (stage_reg[i-1] & stage_reg[i]) | (carry_reg[i-1] & stage_reg[i]);
      end
    end

    // Step 5: Synchronize the input enable signal
    i_en_reg <= i_en;

    // Step 6: Implement the output enable signal
    o_en_reg <= i_en_reg && (stage_reg[STAGES-1] != 0);
  end
end

// Implement the final output result
always @(posedge clk or negedge rst_n) begin
  // Step 7: Reset the output result
  if (!rst_n) begin
    result <= 0;
  end else begin
    // Step 8: Implement the final output result
    result <= {carry_reg[STAGES-1], stage_reg[STAGES-1]};
  end
end

// Step 9: Assign the output signals
assign o_en = o_en_reg;

endmodule