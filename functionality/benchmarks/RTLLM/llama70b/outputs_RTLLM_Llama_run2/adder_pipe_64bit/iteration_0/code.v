// Module Declaration (Implementation Step 1)
module adder_pipe_64bit(
    input clk,
    input rst_n,
    input i_en,
    input [63:0] adda,
    input [63:0] addb,
    output [64:0] result,
    output o_en
);

// Register Declaration (Implementation Step 2)
reg [63:0] adda_reg;
reg [63:0] addb_reg;
reg [63:0] sum_reg;
reg [64:0] result_reg;
reg o_en_reg;

// Pipeline Stage 1: Input Synchronization (Implementation Step 3)
reg i_en_sync;
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset input enable signal synchronization register (Implementation Step 8)
        i_en_sync <= 1'b0;
    end else begin
        // Synchronize input enable signal with clock and reset (Implementation Step 3)
        i_en_sync <= i_en;
    end
end

// Pipeline Stage 2: Addition Operation (Implementation Step 4)
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset input operand registers (Implementation Step 8)
        adda_reg <= 64'd0;
        addb_reg <= 64'd0;
    end else if (i_en_sync) begin
        // Store input operands in registers (Implementation Step 4)
        adda_reg <= adda;
        addb_reg <= addb;
    end
end

// Pipeline Stage 3: Result Calculation (Implementation Step 5)
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset sum register (Implementation Step 8)
        sum_reg <= 64'd0;
    end else if (i_en_sync) begin
        // Calculate sum of input operands (Implementation Step 5)
        sum_reg <= adda_reg + addb_reg;
    end
end

// Pipeline Stage 4: Output Enable Signal Update (Implementation Step 6)
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset output enable signal register (Implementation Step 8)
        o_en_reg <= 1'b0;
    end else if (i_en_sync) begin
        // Update output enable signal (Implementation Step 6)
        o_en_reg <= 1'b1;
    end else begin
        // Reset output enable signal (Implementation Step 8)
        o_en_reg <= 1'b0;
    end
end

// Pipeline Stage 5: Final Result Calculation (Implementation Step 7)
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset result register (Implementation Step 8)
        result_reg <= 65'd0;
    end else if (i_en_sync) begin
        // Calculate final result (Implementation Step 7)
        result_reg <= {1'b0, sum_reg} + 1'b1;
    end
end

// Output Assignment (Implementation Step 7)
assign result = result_reg;
assign o_en = o_en_reg;

endmodule