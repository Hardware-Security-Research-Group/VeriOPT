// Module name: alu
// Input ports: a, b, aluc
// Output ports: r, zero, carry, negative, overflow, flag
module alu(
    input [31:0] a,
    input [31:0] b,
    input [5:0] aluc,
    output reg [31:0] r,
    output reg zero,
    output reg carry,
    output reg negative,
    output reg overflow,
    output reg flag
);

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

// Step 2: Declare internal signals and variables
reg [31:0] res;

// Step 3: Assign inputs to signed wires
// No explicit assignment needed in this implementation

// Step 4: Flag output determination
// Determined inside the always block

// Step 5: Zero output determination
// Determined inside the always block

// Step 6: Always block and case statement
always @(*) begin
    // Step 7: Initialize default values
    zero = 1'b0;
    carry = 1'b0;
    negative = 1'b0;
    overflow = 1'b0;
    flag = 1'bz;

    // Step 8: Perform operations based on control signal
    case (aluc)
        // Step 9: ADD operation
        ADD: begin
            res = a + b;
            if (res == 0) zero = 1'b1;
            else zero = 1'b0;
            if (a[31] == b[31] && res[31] != a[31]) overflow = 1'b1;
            else overflow = 1'b0;
            if (res[31] == 1'b1) negative = 1'b1;
            else negative = 1'b0;
            if (res > 32'd0) carry = 1'b1;
            else carry = 1'b0;
            flag = 1'bz;
        end
        // Step 10: ADDU operation
        ADDU: begin
            res = a + b;
            if (res == 0) zero = 1'b1;
            else zero = 1'b0;
            if (res > 32'd0) carry = 1'b1;
            else carry = 1'b0;
            negative = 1'b0;
            overflow = 1'b0;
            flag = 1'bz;
        end
        // Step 11: SUB operation
        SUB: begin
            res = a - b;
            if (res == 0) zero = 1'b1;
            else zero = 1'b0;
            if (a[31] != b[31] && res[31] == a[31]) overflow = 1'b1;
            else overflow = 1'b0;
            if (res[31] == 1'b1) negative = 1'b1;
            else negative = 1'b0;
            if (res < 32'd0) carry = 1'b1;
            else carry = 1'b0;
            flag = 1'bz;
        end
        // Step 12: SUBU operation
        SUBU: begin
            res = a - b;
            if (res == 0) zero = 1'b1;
            else zero = 1'b0;
            if (res < 32'd0) carry = 1'b1;
            else carry = 1'b0;
            negative = 1'b0;
            overflow = 1'b0;
            flag = 1'bz;
        end
        // Step 13: AND operation
        AND: begin
            res = a & b;
            if (res == 0) zero = 1'b1;
            else zero = 1'b0;
            carry = 1'b0;
            negative = 1'b0;
            overflow = 1'b0;
            flag = 1'bz;
        end
        // Step 14: OR operation
        OR: begin
            res = a | b;
            if (res == 0) zero = 1'b1;
            else zero = 1'b0;
            carry = 1'b0;
            negative = 1'b0;
            overflow = 1'b0;
            flag = 1'bz;
        end
        // Step 15: XOR operation
        XOR: begin
            res = a ^ b;
            if (res == 0) zero = 1'b1;
            else zero = 1'b0;
            carry = 1'b0;
            negative = 1'b0;
            overflow = 1'b0;
            flag = 1'bz;
        end
        // Step 16: NOR operation
        NOR: begin
            res = ~(a | b);
            if (res == 0) zero = 1'b1;
            else zero = 1'b0;
            carry = 1'b0;
            negative = 1'b0;
            overflow = 1'b0;
            flag = 1'bz;
        end
        // Step 17: SLT operation
        SLT: begin
            if (a < b) begin
                res = 32'd1;
                flag = 1'b1;
            end
            else begin
                res = 32'd0;
                flag = 1'b0;
            end
            zero = 1'b0;
            carry = 1'b0;
            negative = 1'b0;
            overflow = 1'b0;
        end
        // Step 18: SLTU operation
        SLTU: begin
            if (a < b) begin
                res = 32'd1;
                flag = 1'b1;
            end
            else begin
                res = 32'd0;
                flag = 1'b0;
            end
            zero = 1'b0;
            carry = 1'b0;
            negative = 1'b0;
            overflow = 1'b0;
        end
        // Step 19: SLL operation
        SLL: begin
            res = a << b[4:0];
            if (res == 0) zero = 1'b1;
            else zero = 1'b0;
            carry = 1'b0;
            negative = 1'b0;
            overflow = 1'b0;
            flag = 1'bz;
        end
        // Step 20: SRL operation
        SRL: begin
            res = a >> b[4:0];
            if (res == 0) zero = 1'b1;
            else zero = 1'b0;
            carry = 1'b0;
            negative = 1'b0;
            overflow = 1'b0;
            flag = 1'bz;
        end
        // Step 21: SRA operation
        SRA: begin
            res = a >>> b[4:0];
            if (res == 0) zero = 1'b1;
            else zero = 1'b0;
            carry = 1'b0;
            negative = 1'b0;
            overflow = 1'b0;
            flag = 1'bz;
        end
        // Step 22: SLLV operation
        SLLV: begin
            res = a << b[4:0];
            if (res == 0) zero = 1'b1;
            else zero = 1'b0;
            carry = 1'b0;
            negative = 1'b0;
            overflow = 1'b0;
            flag = 1'bz;
        end
        // Step 23: SRLV operation
        SRLV: begin
            res = a >> b[4:0];
            if (res == 0) zero = 1'b1;
            else zero = 1'b0;
            carry = 1'b0;
            negative = 1'b0;
            overflow = 1'b0;
            flag = 1'bz;
        end
        // Step 24: SRAV operation
        SRAV: begin
            res = a >>> b[4:0];
            if (res == 0) zero = 1'b1;
            else zero = 1'b0;
            carry = 1'b0;
            negative = 1'b0;
            overflow = 1'b0;
            flag = 1'bz;
        end
        // Step 25: LUI operation
        LUI: begin
            res = {a[15:0], 16'd0};
            if (res == 0) zero = 1'b1;
            else zero = 1'b0;
            carry = 1'b0;
            negative = 1'b0;
            overflow = 1'b0;
            flag = 1'bz;
        end
        // Step 26: Default case
        default: begin
            res = 32'bz;
            zero = 1'b0;
            carry = 1'b0;
            negative = 1'b0;
            overflow = 1'b0;
            flag = 1'bz;
        end
    endcase
    // Step 27: Assign result to output
    r = res;
end

endmodule