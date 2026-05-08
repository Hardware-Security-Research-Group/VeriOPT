// Define the module and its ports
module adder_pipe_64bit #(
  parameter WIDTH = 64, // Define the width of the input and output signals
  parameter STAGES = 16 // Define the number of pipeline stages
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
reg [WIDTH:0] carry_reg [0:STAGES-1];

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
    if (i_en) begin // Fix: use i_en instead of i_en_reg
      // Step 3: First stage: add the input operands
      {carry_reg[0], stage_reg[0]} <= adda + addb;
      for (int i = 1; i < STAGES; i++) begin
        // Step 4: Subsequent stages: add the carry from previous stage
        {carry_reg[i], stage_reg[i]} <= {carry_reg[i-1], stage_reg[i-1]} + {1'b0, carry_reg[i-1]};
      end
    end

    // Step 5: Synchronize the input enable signal
    i_en_reg <= i_en;

    // Step 6: Implement the output enable signal
    if (i_en && stage_reg[STAGES-1] != 0) begin // Fix: use i_en instead of i_en_reg
      o_en_reg <= 1;
    end else begin
      o_en_reg <= 0;
    end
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