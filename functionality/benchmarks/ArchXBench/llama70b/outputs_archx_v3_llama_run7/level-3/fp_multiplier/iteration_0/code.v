// Step 1: Define Parameters and Signals
module floating_point_multiplier(
    input clk,
    input rst,
    input [31:0] a,
    input [31:0] b,
    input [2:0] rnd_mode,
    output reg [31:0] product,
    output reg [2:0] exception_flags
);

parameter EXP_WIDTH = 8;
parameter MANT_WIDTH = 23;
parameter WIDTH = 32;

// Step 2: Extract Exponents and Significands
wire [EXP_WIDTH-1:0] a_exp;
wire [MANT_WIDTH-1:0] a_mant;
wire [EXP_WIDTH-1:0] b_exp;
wire [MANT_WIDTH-1:0] b_mant;

assign a_exp = a[30:23];
assign a_mant = a[22:0];
assign b_exp = b[30:23];
assign b_mant = b[22:0];

// Step 3: Add Exponents and Subtract Bias
wire [EXP_WIDTH-1:0] sum_exp;
parameter BIAS = 127;

assign sum_exp = a_exp + b_exp - BIAS;

// Step 4: Multiply Significands
wire [MANT_WIDTH*2-1:0] prod_mant;
reg [MANT_WIDTH*2-1:0] prod_mant_reg;

always @(posedge clk or negedge rst) begin
    if (!rst) begin
        prod_mant_reg <= 'd0;
    end else begin
        prod_mant_reg <= prod_mant;
    end
end

assign prod_mant = a_mant * b_mant;

// Step 5: Normalize Result
wire [MANT_WIDTH*2-1:0] norm_mant;
reg [MANT_WIDTH*2-1:0] norm_mant_reg;
wire [EXP_WIDTH-1:0] norm_exp;
reg [EXP_WIDTH-1:0] norm_exp_reg;

always @(posedge clk or negedge rst) begin
    if (!rst) begin
        norm_mant_reg <= 'd0;
        norm_exp_reg <= 'd0;
    end else begin
        norm_mant_reg <= norm_mant;
        norm_exp_reg <= norm_exp;
    end
end

assign norm_mant = prod_mant_reg[MANT_WIDTH*2-1] ? prod_mant_reg >> 1 : prod_mant_reg;
assign norm_exp = prod_mant_reg[MANT_WIDTH*2-1] ? sum_exp + 1 : sum_exp;

// Step 6: Apply Rounding Mode
wire [MANT_WIDTH-1:0] round_mant;
reg [MANT_WIDTH-1:0] round_mant_reg;
wire [EXP_WIDTH-1:0] round_exp;
reg [EXP_WIDTH-1:0] round_exp_reg;

always @(posedge clk or negedge rst) begin
    if (!rst) begin
        round_mant_reg <= 'd0;
        round_exp_reg <= 'd0;
    end else begin
        round_mant_reg <= round_mant;
        round_exp_reg <= round_exp;
    end
end

assign round_mant = rnd_mode[2] ? (norm_mant_reg[MANT_WIDTH-1:0] + 1) : norm_mant_reg[MANT_WIDTH-1:0];
assign round_exp = rnd_mode[2] ? norm_exp_reg + 1 : norm_exp_reg;

// Step 7: Detect Exceptions
wire overflow;
wire underflow;
wire invalid_operation;

assign overflow = round_exp_reg >= (1 << EXP_WIDTH) - 1;
assign underflow = round_exp_reg < -BIAS;
assign invalid_operation = (a_exp == 0 && a_mant == 0) || (b_exp == 0 && b_mant == 0);

// Step 8: Pipeline Critical Stages
reg [2:0] exception_flags_reg;

always @(posedge clk or negedge rst) begin
    if (!rst) begin
        exception_flags_reg <= 'd0;
    end else begin
        exception_flags_reg <= {overflow, underflow, invalid_operation};
    end
end

assign exception_flags = exception_flags_reg;

// Step 9: Integrate Exception Handling Logic
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        product <= 'd0;
    end else begin
        if (overflow) begin
            product <= {1'b1, {EXP_WIDTH-1{1'b1}}, {MANT_WIDTH{1'b0}}};
        end else if (underflow) begin
            product <= {1'b0, {EXP_WIDTH-1{1'b0}}, {MANT_WIDTH{1'b0}}};
        end else if (invalid_operation) begin
            product <= {1'b1, {EXP_WIDTH-1{1'b1}}, {MANT_WIDTH{1'b1}}};
        end else begin
            product <= {round_exp_reg, round_mant_reg};
        end
    end
end

endmodule