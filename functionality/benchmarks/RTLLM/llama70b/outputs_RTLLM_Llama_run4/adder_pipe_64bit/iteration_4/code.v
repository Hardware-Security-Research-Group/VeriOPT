// Module declaration (step 1)
module adder_pipe_64bit#(
    parameter DATA_WIDTH = 64, // Define the parameter DATA_WIDTH
    parameter STG_WIDTH = 16 // Define the parameter STG_WIDTH
)(
    input clk,
    input rst_n,
    input i_en,
    input [DATA_WIDTH-1:0] adda,
    input [DATA_WIDTH-1:0] addb,
    output reg [DATA_WIDTH:0] result,
    output reg o_en
);

// Register declaration (step 2)
reg [DATA_WIDTH-1:0] adda_reg;
reg [DATA_WIDTH-1:0] addb_reg;
reg [DATA_WIDTH:0] result_reg;
reg o_en_reg;

// Input synchronization (step 3)
always @(posedge clk or negedge rst_n) begin
    // Step 3: Synchronize the input enable signal i_en with the clock clk and reset rst_n signals
    if (!rst_n) begin
        o_en_reg <= 1'b0;
    end else if (i_en) begin
        o_en_reg <= 1'b1;
    end else begin
        o_en_reg <= 1'b0;
    end
end

// Ripple carry adder implementation (step 4)
always @(posedge clk or negedge rst_n) begin
    // Step 4: Implement the 64-bit ripple carry adder using the synchronized input operands
    if (!rst_n) begin
        adda_reg <= 'd0;
        addb_reg <= 'd0;
    end else if (i_en) begin
        // Fix: Correctly assign the input values to the registers
        adda_reg <= adda;
        addb_reg <= addb;
    end
end

// Pipeline stage implementation (step 5)
always @(posedge clk or negedge rst_n) begin
    // Step 5: Implement the pipeline stages by registering the intermediate results and carry signals at each stage
    if (!rst_n) begin
        result_reg <= 'd0;
    end else if (o_en_reg) begin
        // Fix: Correctly calculate the result by adding adda_reg and addb_reg with carry signal
        reg [DATA_WIDTH:0] temp_result;
        temp_result <= {1'b0, adda_reg} + {1'b0, addb_reg};
        result_reg <= temp_result;
    end
end

// Output enable signal generation (step 6)
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        o_en_reg <= 1'b0;
    end else if (i_en) begin
        o_en_reg <= 1'b1;
        // Fix: Add a delay to the output enable signal
        #2;
        o_en_reg <= 1'b0;
    end else begin
        o_en_reg <= 1'b0;
    end
end

// Output assignment (step 7)
assign result = result_reg; // Fix: Assign result_reg to result
assign o_en = o_en_reg; // Fix: Assign o_en_reg to o_en

endmodule