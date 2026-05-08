// Step 1: Define parameters for control signals
parameter ADD = 6'b100000;
parameter ADDU = 6'b100001;
parameter SUB = 6'b100010;
parameter SUBU = 6'b100011;
parameter AND = 6'b100100;
parameter OR = 6'b100101;
parameter XOR = 6'b100110;
parameter NOR = 6'b100111;
parameter SLT = 6'b101010;
parameter SLTU = 6'b101011;
parameter SLL = 6'b000000;
parameter SRL = 6'b000010;
parameter SRA = 6'b000011;
parameter SLLV = 6'b000100;
parameter SRLV = 6'b000110;
parameter SRAV = 6'b000111;
parameter LUI = 6'b001111;

// Module definition
module alu(
    // Step 2: Declare input and output ports
    input [31:0] a, // 32-bit input operand
    input [31:0] b, // 32-bit input operand
    input [5:0] aluc, // 6-bit control signal for selecting the operation to be performed
    output [31:0] r, // 32-bit output representing the result of the operation
    output zero, // 1-bit output indicating whether the result is zero
    output carry, // 1-bit output indicating whether a carry occurred during the operation
    output negative, // 1-bit output indicating whether the result is negative
    output overflow, // 1-bit output indicating whether an overflow occurred during the operation
    output flag // 1-bit output representing a general flag, which is set based on specific operations (SLT and SLTU)
);

// Step 3: Assign input operands to signed wires
wire signed [31:0] a_signed;
wire signed [31:0] b_signed;
assign a_signed = a;
assign b_signed = b;

// Step 4: Determine flag output
// Set flag to '1' when operation is SLT or SLTU, and 'z' (high-impedance) otherwise
reg flag_reg;
always @(*) begin
    case (aluc)
        SLT, SLTU: flag_reg = 1'b1;
        default: flag_reg = 1'bz;
    endcase
end
assign flag = flag_reg;

// Step 5: Determine zero output
// Set zero to '1' when result is all zeros, and '0' otherwise
reg zero_reg;
always @(*) begin
    if (r == 32'd0) begin
        zero_reg = 1'b1;
    end else begin
        zero_reg = 1'b0;
    end
end
assign zero = zero_reg;

// Step 6: Implement case statement for operations
reg [31:0] res;
always @(*) begin
    case (aluc)
        ADD: res = a_signed + b_signed;
        ADDU: res = a + b;
        SUB: res = a_signed - b_signed;
        SUBU: res = a - b;
        AND: res = a & b;
        OR: res = a | b;
        XOR: res = a ^ b;
        NOR: res = ~(a | b);
        SLT: res = (a_signed < b_signed) ? 32'd1 : 32'd0;
        SLTU: res = (a < b) ? 32'd1 : 32'd0;
        SLL: res = a << b[4:0];
        SRL: res = a >> b[4:0];
        SRA: res = a_signed >>> b[4:0];
        SLLV: res = a << a[4:0];
        SRLV: res = a >> a[4:0];
        SRAV: res = a_signed >>> a[4:0];
        LUI: res = {b[15:0], 16'd0}; // Fix: LUI operation now loads upper 16 bits of b into upper 16 bits of result
        default: res = 32'bz;
    endcase
end
assign r = res;

// Step 7: Handle invalid control signal
// If control signal (aluc) does not match any defined operation, assign result as 'z' (high-impedance)
// Already handled in the case statement

// Step 8: Implement overflow and carry detection
reg overflow_reg;
reg carry_reg;
always @(*) begin
    case (aluc)
        ADD, SUB: begin
            if (a_signed + b_signed > 32'sd2147483647 || a_signed + b_signed < 32'sd-2147483648) begin
                overflow_reg = 1'b1;
            end else begin
                overflow_reg = 1'b0;
            end
            if (a + b > 32'd4294967295) begin
                carry_reg = 1'b1;
            end else begin
                carry_reg = 1'b0;
            end
        end
        ADDU, SUBU: begin
            signed [31:0] temp; // Fix: Define temp as signed
            temp = a + b;
            if (temp > 32'sd2147483647) begin // Fix: Compare temp to signed value
                carry_reg = 1'b1;
                overflow_reg = 1'b1;
            end else if (temp < 32'sd-2147483648) begin // Fix: Compare temp to signed value
                carry_reg = 1'b1;
                overflow_reg = 1'b1;
            end else begin
                carry_reg = 1'b0;
                overflow_reg = 1'b0;
            end
        end
        default: begin
            overflow_reg = 1'b0;
            carry_reg = 1'b0;
        end
    endcase
end
assign overflow = overflow_reg;
assign carry = carry_reg;

// Step 9: Implement negative detection
reg negative_reg;
always @(*) begin
    if (res[31] == 1'b1) begin
        negative_reg = 1'b1;
    end else begin
        negative_reg = 1'b0;
    end
end
assign negative = negative_reg;

// Step 10: Finalize module
// Already finalized
endmodule