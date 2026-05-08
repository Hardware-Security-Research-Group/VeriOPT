// Define the module name and input/output ports
module alu(
    input [31:0] a,
    input [31:0] b,
    input [5:0] aluc,
    output [31:0] r,
    output zero,
    output carry,
    output negative,
    output overflow,
    output flag
);

// Step 1: Define the parameters for the control signals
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

// Step 2: Declare the input and output ports
// Already done in the module definition

// Step 3: Assign the input operands to signed wires
// No need to assign to signed wires, as Verilog can handle signed operations directly

// Step 4: Implement the always block with a case statement
reg [31:0] res;
reg zero_reg;
reg carry_reg;
reg negative_reg;
reg overflow_reg;
reg flag_reg;

always @(*) begin
    // Step 5: Handle each operation
    case (aluc)
        // Arithmetic operations
        ADD: begin
            // Step 5a: Perform the operation using the assigned input operands
            res = a + b;
            // Step 5b: Set the zero, carry, negative, and overflow outputs accordingly
            zero_reg = (res == 0);
            carry_reg = (a[31] + b[31] + 1 > 1);
            negative_reg = res[31];
            overflow_reg = (a[31] == b[31] && a[31] != res[31]);
            flag_reg = 1'bz;
        end
        ADDU: begin
            res = a + b;
            zero_reg = (res == 0);
            carry_reg = (a[31] + b[31] + 1 > 1);
            negative_reg = res[31];
            overflow_reg = 0;
            flag_reg = 1'bz;
        end
        SUB: begin
            res = a - b;
            zero_reg = (res == 0);
            carry_reg = (a[31] - b[31] + 1 < 0);
            negative_reg = res[31];
            overflow_reg = (a[31] != b[31] && a[31] != res[31]);
            flag_reg = 1'bz;
        end
        SUBU: begin
            res = a - b;
            zero_reg = (res == 0);
            carry_reg = (a[31] - b[31] + 1 < 0);
            negative_reg = res[31];
            overflow_reg = 0;
            flag_reg = 1'bz;
        end
        // Logical operations
        AND: begin
            res = a & b;
            zero_reg = (res == 0);
            carry_reg = 0;
            negative_reg = res[31];
            overflow_reg = 0;
            flag_reg = 1'bz;
        end
        OR: begin
            res = a | b;
            zero_reg = (res == 0);
            carry_reg = 0;
            negative_reg = res[31];
            overflow_reg = 0;
            flag_reg = 1'bz;
        end
        XOR: begin
            res = a ^ b;
            zero_reg = (res == 0);
            carry_reg = 0;
            negative_reg = res[31];
            overflow_reg = 0;
            flag_reg = 1'bz;
        end
        NOR: begin
            res = ~(a | b);
            zero_reg = (res == 0);
            carry_reg = 0;
            negative_reg = res[31];
            overflow_reg = 0;
            flag_reg = 1'bz;
        end
        // Comparison operations
        SLT: begin
            res = (a < b) ? 1 : 0;
            zero_reg = (res == 0);
            carry_reg = 0;
            negative_reg = res[0];
            overflow_reg = 0;
            flag_reg = res[0];
        end
        SLTU: begin
            res = (a < b) ? 1 : 0;
            zero_reg = (res == 0);
            carry_reg = 0;
            negative_reg = res[0];
            overflow_reg = 0;
            flag_reg = res[0];
        end
        // Shift operations
        SLL: begin
            res = a << b[4:0];
            zero_reg = (res == 0);
            carry_reg = 0;
            negative_reg = res[31];
            overflow_reg = 0;
            flag_reg = 1'bz;
        end
        SRL: begin
            res = a >> b[4:0];
            zero_reg = (res == 0);
            carry_reg = 0;
            negative_reg = res[31];
            overflow_reg = 0;
            flag_reg = 1'bz;
        end
        SRA: begin
            res = a >>> b[4:0];
            zero_reg = (res == 0);
            carry_reg = 0;
            negative_reg = res[31];
            overflow_reg = 0;
            flag_reg = 1'bz;
        end
        // Load Upper Immediate operation
        LUI: begin
            res = {a[15:0], 16'b0};
            zero_reg = (res == 0);
            carry_reg = 0;
            negative_reg = res[31];
            overflow_reg = 0;
            flag_reg = 1'bz;
        end
        // Default case
        default: begin
            res = 32'bz;
            zero_reg = 1'bz;
            carry_reg = 1'bz;
            negative_reg = 1'bz;
            overflow_reg = 1'bz;
            flag_reg = 1'bz;
        end
    endcase
end

// Step 6: Assign the outputs
assign r = res;
assign zero = zero_reg;
assign carry = carry_reg;
assign negative = negative_reg;
assign overflow = overflow_reg;
assign flag = flag_reg;

endmodule