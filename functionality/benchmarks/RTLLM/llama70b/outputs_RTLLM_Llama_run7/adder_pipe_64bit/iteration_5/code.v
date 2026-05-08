// Step 1: Module Declaration and Parameter Definition
// Define the parameters DATA_WIDTH and STG_WIDTH
module adder_pipe_64bit#(
  parameter DATA_WIDTH = 64,
  parameter STG_WIDTH = 16
)(
  input clk,
  input rst_n,
  input i_en,
  input [DATA_WIDTH-1:0] adda,
  input [DATA_WIDTH-1:0] addb,
  output [DATA_WIDTH:0] result,
  output reg o_en
);

// Step 2: Register Declaration
// Use the parameters DATA_WIDTH and STG_WIDTH to define the registers
reg [DATA_WIDTH-1:0] adda_reg; // register to store input operand adda
reg [DATA_WIDTH-1:0] addb_reg; // register to store input operand addb
reg [DATA_WIDTH-1:0] sum_reg [STG_WIDTH-1:0]; // STG_WIDTH pipeline stages
reg [DATA_WIDTH-1:0] carry_reg [STG_WIDTH-1:0]; // STG_WIDTH pipeline stages
reg [STG_WIDTH-1:0] stage_en; // enable signal for each pipeline stage
reg [STG_WIDTH-1:0] stage_valid; // valid signal for each pipeline stage
reg [7:0] counter; // counter to count clock cycles

// Step 3: Pipeline Stage Implementation
// Implement the first pipeline stage to store the input operands adda and addb
always @(posedge clk or negedge rst_n) begin
  if (~rst_n) begin
    adda_reg <= 'd0; // reset adda_reg
    addb_reg <= 'd0; // reset addb_reg
    stage_en[0] <= 1'b0; // reset stage_en
    stage_valid[0] <= 1'b0; // reset stage_valid
    counter <= 8'd0; // reset counter
  end else if (i_en) begin
    // Fix: Only store input operands when i_en is asserted
    adda_reg <= adda; // store input operand adda
    addb_reg <= addb; // store input operand addb
    stage_en[0] <= 1'b1; // set stage_en
    stage_valid[0] <= 1'b0; // reset stage_valid
    counter <= counter + 1'b1; // increment counter
  end else begin
    // Fix: Do nothing when i_en is not asserted
    adda_reg <= adda_reg; // hold adda_reg
    addb_reg <= addb_reg; // hold addb_reg
    stage_en[0] <= stage_en[0]; // hold stage_en
    stage_valid[0] <= stage_valid[0]; // hold stage_valid
    counter <= counter; // hold counter
  end
end

// Implement subsequent pipeline stages to calculate the sum values and carry signals
genvar i;
generate
  for (i = 1; i < STG_WIDTH; i++) begin
    always @(posedge clk or negedge rst_n) begin
      if (~rst_n) begin
        sum_reg[i] <= 'd0; // reset sum_reg
        carry_reg[i] <= 'd0; // reset carry_reg
        stage_en[i] <= 1'b0; // reset stage_en
        stage_valid[i] <= 1'b0; // reset stage_valid
      end else if (stage_en[i-1] && i_en && counter >= STG_WIDTH) begin
        // Fix: Only calculate sum and carry when i_en is asserted and counter is greater than or equal to STG_WIDTH
        sum_reg[i] <= sum_reg[i-1] + adda_reg + addb_reg; // calculate sum
        carry_reg[i] <= (sum_reg[i-1] + adda_reg + addb_reg) >> DATA_WIDTH; // calculate carry
        stage_en[i] <= 1'b1; // set stage_en
        stage_valid[i] <= 1'b0; // reset stage_valid
      end else begin
        sum_reg[i] <= sum_reg[i]; // hold sum_reg
        carry_reg[i] <= carry_reg[i]; // hold carry_reg
        stage_en[i] <= stage_en[i]; // hold stage_en
        stage_valid[i] <= stage_valid[i]; // hold stage_valid
      end
    end
  end
endgenerate

// Fix: Update o_en signal when counter is greater than or equal to STG_WIDTH
always @(posedge clk or negedge rst_n) begin
  if (~rst_n) begin
    o_en <= 1'b0; // reset o_en
  end else if (counter >= STG_WIDTH && i_en) begin
    o_en <= 1'b1; // set o_en
  end else begin
    o_en <= o_en; // hold o_en
  end
end

// Step 4: Carry Signal Calculation
// Calculate the carry signal for each pipeline stage
always @(posedge clk or negedge rst_n) begin
  if (~rst_n) begin
    carry_reg[0] <= 'd0; // reset carry_reg
  end else if (i_en) begin
    carry_reg[0] <= (adda_reg + addb_reg) >> DATA_WIDTH; // calculate carry
  end else begin
    carry_reg[0] <= carry_reg[0]; // hold carry_reg
  end
end

// Step 5: Output Port Assignment
// Assign the calculated sum values and carry signals to the output port
assign result = {carry_reg[STG_WIDTH-1], sum_reg[STG_WIDTH-1]};

endmodule