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
reg [WIDTH:0] stage_reg [0:STAGES-1];

// Define the output enable signal
reg o_en_reg;

// Implement the pipeline registers
always @(posedge clk or negedge rst_n) begin
  // Step 1: Reset the pipeline registers
  if (!rst_n) begin
    for (int i = 0; i < STAGES; i++) begin
      stage_reg[i] <= 0;
    end
    o_en_reg <= 0;
  end else begin
    // Step 2: Implement the addition logic for each pipeline stage
    if (i_en) begin // Fix: use i_en to enable the addition
      // Step 3: First stage: add the input operands
      stage_reg[0] <= {1'b0, adda} + {1'b0, addb};
      for (int i = 1; i < STAGES; i++) begin
        // Step 4: Subsequent stages: add the carry from previous stage
        stage_reg[i] <= stage_reg[i-1] + {1'b0, stage_reg[i-1][WIDTH-1:0]};
      end
    end else begin // Fix: reset the pipeline registers when i_en is low
      for (int i = 0; i < STAGES; i++) begin
        stage_reg[i] <= 0;
      end
    end

    // Step 5: Implement the output enable signal
    if (i_en && stage_reg[STAGES-1][WIDTH] == 1) begin
      o_en_reg <= 1;
    end else begin
      o_en_reg <= 0;
    end
  end
end

// Implement the final output result
always @(posedge clk or negedge rst_n) begin
  // Step 6: Reset the output result
  if (!rst_n) begin
    result <= 0;
  end else begin
    // Step 7: Implement the final output result
    result <= stage_reg[STAGES-1];
  end
end

// Step 8: Assign the output signals
assign o_en = o_en_reg;

endmodule