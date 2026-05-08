// Step 1: Parameterization and Module Declaration
module floating_point_adder(
    input clk,
    input rst,
    input [31:0] a,
    input [31:0] b,
    input [2:0] rnd_mode, // Optional: controls rounding mode
    output reg [31:0] sum,
    output reg [2:0] exception_flags
);

// Define parameters for the floating point format
parameter EXP_WIDTH = 8;
parameter MANT_WIDTH = 23;
parameter WIDTH = EXP_WIDTH + MANT_WIDTH + 1;

// Step 2: Floating Point Number Separation
wire [EXP_WIDTH-1:0] a_exp;
wire [MANT_WIDTH-1:0] a_mant;
wire a_sign;
assign a_exp = a[30:23];
assign a_mant = a[22:0];
assign a_sign = a[31];

wire [EXP_WIDTH-1:0] b_exp;
wire [MANT_WIDTH-1:0] b_mant;
wire b_sign;
assign b_exp = b[30:23];
assign b_mant = b[22:0];
assign b_sign = b[31];

// Step 3: Exponent Alignment
// Fix: Changed wire to reg for aligned_exp, aligned_mant_a, aligned_mant_b
reg [EXP_WIDTH-1:0] aligned_exp; // Fix: Changed wire to reg
reg [MANT_WIDTH-1:0] aligned_mant_a; // Fix: Changed wire to reg
reg [MANT_WIDTH-1:0] aligned_mant_b; // Fix: Changed wire to reg
always @(a_exp, b_exp, a_mant, b_mant) begin
    if (a_exp > b_exp) begin
        aligned_exp = a_exp;
        aligned_mant_a = a_mant;
        aligned_mant_b = b_mant >> (a_exp - b_exp);
    end else if (a_exp < b_exp) begin
        aligned_exp = b_exp;
        aligned_mant_a = a_mant >> (b_exp - a_exp);
        aligned_mant_b = b_mant;
    end else begin
        aligned_exp = a_exp;
        aligned_mant_a = a_mant;
        aligned_mant_b = b_mant;
    end
end

// Step 4: Significand Addition
// Fix: Changed wire to reg for sum_mant
reg [MANT_WIDTH-1:0] sum_mant; // Fix: Changed wire to reg
always @(aligned_mant_a, aligned_mant_b, a_sign, b_sign) begin
    if (a_sign == b_sign) begin
        sum_mant = aligned_mant_a + aligned_mant_b;
    end else begin
        sum_mant = aligned_mant_a - aligned_mant_b;
    end
end

// Step 5: Normalization
// Fix: Changed wire to reg for normalized_exp, normalized_mant
reg [EXP_WIDTH-1:0] normalized_exp; // Fix: Changed wire to reg
reg [MANT_WIDTH-1:0] normalized_mant; // Fix: Changed wire to reg
always @(sum_mant, aligned_exp) begin
    if (sum_mant[22] == 1) begin
        normalized_exp = aligned_exp + 1;
        normalized_mant = sum_mant >> 1;
    end else begin
        normalized_exp = aligned_exp;
        normalized_mant = sum_mant;
    end
end

// Step 6: Rounding
// Fix: Changed wire to reg for rounded_mant
reg [MANT_WIDTH-1:0] rounded_mant; // Fix: Changed wire to reg
always @(normalized_mant, rnd_mode) begin
    case (rnd_mode)
        3'b000: // Round to nearest
            if (normalized_mant[22] == 1) begin
                rounded_mant = normalized_mant + 1;
            end else begin
                rounded_mant = normalized_mant;
            end
        3'b001: // Round toward zero
            rounded_mant = normalized_mant;
        3'b010: // Round toward positive infinity
            if (normalized_mant[22] == 1) begin
                rounded_mant = normalized_mant + 1;
            end else begin
                rounded_mant = normalized_mant;
            end
        3'b011: // Round toward negative infinity
            if (normalized_mant[22] == 1) begin
                rounded_mant = normalized_mant - 1;
            end else begin
                rounded_mant = normalized_mant;
            end
        default: // Round to nearest
            if (normalized_mant[22] == 1) begin
                rounded_mant = normalized_mant + 1;
            end else begin
                rounded_mant = normalized_mant;
            end
    endcase
end

// Step 7: Exception Detection
always @(a, b, sum_mant) begin
    if (a == 32'b0 || b == 32'b0) begin
        exception_flags = 3'b001; // Underflow
    end else if (sum_mant[22] == 1) begin
        exception_flags = 3'b010; // Overflow
    end else begin
        exception_flags = 3'b000; // No exception
    end
end

// Step 8: Result Formation
always @(clk) begin
    if (rst == 1'b0) begin
        sum <= 32'b0;
    end else begin
        sum <= {a_sign, normalized_exp, rounded_mant};
    end
end

// Step 9: Pipelining and Timing Optimization
// Implementing a 3-stage pipeline to optimize timing
reg [31:0] stage1_result;
reg [31:0] stage2_result;
reg [31:0] stage3_result;

always @(posedge clk) begin
    if (rst == 1'b0) begin
        stage1_result <= 32'b0;
        stage2_result <= 32'b0;
        stage3_result <= 32'b0;
    end else begin
        stage1_result <= {a_sign, aligned_exp, sum_mant}; // Stage 1: Exponent alignment and significand addition
        stage2_result <= {a_sign, normalized_exp, normalized_mant}; // Stage 2: Normalization
        stage3_result <= {a_sign, normalized_exp, rounded_mant}; // Stage 3: Rounding
        sum <= stage3_result; // Final result
    end
end

// Step 10: Testing and Verification
// Creating a separate testbench module is recommended for testing and verification

endmodule