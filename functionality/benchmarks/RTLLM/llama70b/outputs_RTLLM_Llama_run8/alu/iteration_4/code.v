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
reg signed [31:0] a_signed, b_signed;

// Step 3: Assign inputs to signed wires
always @(*) begin
    a_signed = a;
    b_signed = b;
end

// Step 4: Flag output determination
always @(*) begin
    if (aluc == SLT || aluc == SLTU) begin
        flag = 1'b1;
    end
    else begin
        flag = 1'b0;
    end
end

// Step 5: Zero output determination
always @(*) begin
    zero = (res == 0)? 1'b1 : 1'b0;
end

// Step 6: Always block and case statement
always @(*) begin
    // Check if the inputs are valid
    if (a > 32'd4294967295 || b > 32'd4294967295) begin
        // Handle invalid inputs
        $display("Error: Inputs are not properly bounded.");
        r = 32'bz;
        zero = 1'b0;
        carry = 1'b0;
        negative = 1'b0;
        overflow = 1'b0;
        flag = 1'b0;
    end
    else begin
        case (aluc)
            // Step 7: ADD operation
            ADD: begin
                res = a_signed + b_signed;
                if (res == 0) zero = 1'b1;
                else zero = 1'b0;
                if (a_signed[31] == b_signed[31] && res[31]!= a_signed[31]) overflow = 1'b1;
                else overflow = 1'b0;
                if (res[31] == 1'b1) negative = 1'b1;
                else negative = 1'b0;
                if (res > 32'd0) carry = 1'b1;
                else carry = 1'b0;
                flag = 1'b0; // Fix: Reset flag to 0 for non-SLT/SLTU operations
            end
            // Step 8: ADDU operation
            ADDU: begin
                res = a + b;
                if (res == 0) zero = 1'b1;
                else zero = 1'b0;
                if (res > 32'd0) carry = 1'b1;
                else carry = 1'b0;
                negative = 1'b0;
                overflow = 1'b0;
                flag = 1'b0; // Fix: Reset flag to 0 for non-SLT/SLTU operations
            end
            // Step 9: SUB operation
            SUB: begin
                res = a_signed - b_signed;
                if (res == 0) zero = 1'b1;
                else zero = 1'b0;
                if (a_signed[31]!= b_signed[31] && res[31] == a_signed[31]) overflow = 1'b1;
                else overflow = 1'b0;
                if (res[31] == 1'b1) negative = 1'b1;
                else negative = 1'b0;
                if (res < 32'd0) carry = 1'b1;
                else carry = 1'b0;
                flag = 1'b0; // Fix: Reset flag to 0 for non-SLT/SLTU operations
            end
            // Step 10: SUBU operation
            SUBU: begin
                res = a - b;
                if (res == 0) zero = 1'b1;
                else zero = 1'b0;
                if (res < 32'd0) carry = 1'b1;
                else carry = 1'b0;
                negative = 1'b0;
                overflow = 1'b0;
                flag = 1'b0; // Fix: Reset flag to 0 for non-SLT/SLTU operations
            end
            // Step 11: AND operation
            AND: begin
                res = a & b;
                if (res == 0) zero = 1'b1;
                else zero = 1'b0;
                carry = 1'b0;
                negative = 1'b0;
                overflow = 1'b0;
                flag = 1'b0; // Fix: Reset flag to 0 for non-SLT/SLTU operations
            end
            // Step 12: OR operation
            OR: begin
                res = a | b;
                if (res == 0) zero = 1'b1;
                else zero = 1'b0;
                carry = 1'b0;
                negative = 1'b0;
                overflow = 1'b0;
                flag = 1'b0; // Fix: Reset flag to 0 for non-SLT/SLTU operations
            end
            // Step 13: XOR operation
            XOR: begin
                res = a ^ b;
                if (res == 0) zero = 1'b1;
                else zero = 1'b0;
                carry = 1'b0;
                negative = 1'b0;
                overflow = 1'b0;
                flag = 1'b0; // Fix: Reset flag to 0 for non-SLT/SLTU operations
            end
            // Step 14: NOR operation
            NOR: begin
                res = ~(a | b);
                if (res == 0) zero = 1'b1;
                else zero = 1'b0;
                carry = 1'b0;
                negative = 1'b0;
                overflow = 1'b0;
                flag = 1'b0; // Fix: Reset flag to 0 for non-SLT/SLTU operations
            end
            // Step 15: SLT operation
            SLT: begin
                if (a_signed < b_signed) begin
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
            // Step 16: SLTU operation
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
            // Step 17: SLL operation
            SLL: begin
                res = a << b[4:0];
                if (res == 0) zero = 1'b1;
                else zero = 1'b0;
                carry = 1'b0;
                negative = 1'b0;
                overflow = 1'b0;
                flag = 1'b0; // Fix: Reset flag to 0 for non-SLT/SLTU operations
            end
            // Step 18: SRL operation
            SRL: begin
                res = a >> b[4:0];
                if (res == 0) zero = 1'b1;
                else zero = 1'b0;
                carry = 1'b0;
                negative = 1'b0;
                overflow = 1'b0;
                flag = 1'b0; // Fix: Reset flag to 0 for non-SLT/SLTU operations
            end
            // Step 19: SRA operation
            SRA: begin
                res = a >> b[4:0];
                if (res == 0) zero = 1'b1;
                else zero = 1'b0;
                carry = 1'b0;
                negative = 1'b0;
                overflow = 1'b0;
                flag = 1'b0; // Fix: Reset flag to 0 for non-SLT/SLTU operations
            end
            // Step 20: SLLV operation
            SLLV: begin
                res = a << b[4:0];
                if (res == 0) zero = 1'b1;
                else zero = 1'b0;
                carry = 1'b0;
                negative = 1'b0;
                overflow = 1'b0;
                flag = 1'b0; // Fix: Reset flag to 0 for non-SLT/SLTU operations
            end
            // Step 21: SRLV operation
            SRLV: begin
                res = a >> b[4:0];
                if (res == 0) zero = 1'b1;
                else zero = 1'b0;
                carry = 1'b0;
                negative = 1'b0;
                overflow = 1'b0;
                flag = 1'b0; // Fix: Reset flag to 0 for non-SLT/SLTU operations
            end
            // Step 22: SRAV operation
            SRAV: begin
                res = a >> b[4:0];
                if (res == 0) zero = 1'b1;
                else zero = 1'b0;
                carry = 1'b0;
                negative = 1'b0;
                overflow = 1'b0;
                flag = 1'b0; // Fix: Reset flag to 0 for non-SLT/SLTU operations
            end
            // Step 23: LUI operation
            LUI: begin
                res = {a[15:0], 16'd0};
                if (res == 0) zero = 1'b1;
                else zero = 1'b0;
                carry = 1'b0;
                negative = 1'b0;
                overflow = 1'b0;
                flag = 1'b0; // Fix: Reset flag to 0 for non-SLT/SLTU operations
            end
            // Step 24: Default case
            default: begin
                // Fix: Handle unsupported operations
                $display("Error: Unsupported operation.");
                r = 32'bz;
                zero = 1'b0;
                carry = 1'b0;
                negative = 1'b0;
                overflow = 1'b0;
                flag = 1'b0;
            end
        endcase
    end
end

endmodule