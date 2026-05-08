module alu (
    input [31:0] a,          // Step 1: Define input operand 'a'
    input [31:0] b,          // Step 1: Define input operand 'b'
    input [5:0] aluc,        // Step 1: Define input control signal 'aluc' for operation selection
    output reg [31:0] r,     // Step 1: Define output 'r' for the result
    output reg zero,         // Step 1: Define output 'zero' to indicate if result is zero
    output reg carry,        // Step 1: Define output 'carry' to indicate if there is a carry bit
    output reg negative,     // Step 1: Define output 'negative' to indicate if result is negative
    output reg overflow,     // Step 1: Define output 'overflow' to indicate if overflow occurs
    output reg flag          // Step 1: Define output 'flag' for specific operations
);

// Step 2: Define parameters for each ALU operation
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

// Step 3: Declare registers and wires
reg [32:0] res;                 // Step 3: Register to hold intermediate result and carry out
wire signed [31:0] signed_a = a; // Step 3: Wire for signed operand 'a'
wire signed [31:0] signed_b = b; // Step 3: Wire for signed operand 'b'
wire [31:0] unsigned_a = a;      // Step 3: Wire for unsigned operand 'a'
wire [31:0] unsigned_b = b;      // Step 3: Wire for unsigned operand 'b'

// Step 5: Implement ALU operations in an always block
always @(*) begin
    case (aluc)
        ADD: begin
            // Step 5: Perform ADD operation
            res = {1'b0, a} + {1'b0, b};
            carry = res[32]; // Step 6: Calculate carry
            overflow = (a[31] == b[31]) && (r[31] != a[31]); // Step 6: Calculate overflow
        end
        ADDU: begin
            // Step 5: Perform ADDU operation
            res = {1'b0, a} + {1'b0, b};
            carry = res[32]; // Step 6: Calculate carry
            overflow = 0;    // No overflow for unsigned addition
        end
        SUB: begin
            // Step 5: Perform SUB operation
            res = {1'b0, a} - {1'b0, b};
            carry = ~res[32]; // Step 6: Calculate carry
            overflow = (a[31] != b[31]) && (r[31] != a[31]); // Step 6: Calculate overflow
        end
        SUBU: begin
            // Step 5: Perform SUBU operation
            res = {1'b0, a} - {1'b0, b};
            carry = ~res[32]; // Step 6: Calculate carry
            overflow = 0;     // No overflow for unsigned subtraction
        end
        AND: res = {1'b0, a & b}; // Step 5: Perform AND operation
        OR: res = {1'b0, a | b};  // Step 5: Perform OR operation
        XOR: res = {1'b0, a ^ b}; // Step 5: Perform XOR operation
        NOR: res = {1'b0, ~(a | b)}; // Step 5: Perform NOR operation
        SLT: begin
            // Step 5: Perform SLT operation
            res = {1'b0, signed_a < signed_b};
            flag = res[0]; // Step 4: Determine flag for SLT
        end
        SLTU: begin
            // Step 5: Perform SLTU operation
            res = {1'b0, unsigned_a < unsigned_b};
            flag = res[0]; // Step 4: Determine flag for SLTU
        end
        SLL: res = {1'b0, b << a[4:0]}; // Step 5: Perform SLL operation
        SRL: res = {1'b0, b >> a[4:0]}; // Step 5: Perform SRL operation
        SRA: res = {1'b0, $signed(b) >>> a[4:0]}; // Step 5: Perform SRA operation
        SLLV: res = {1'b0, b << a[4:0]}; // Step 5: Perform SLLV operation
        SRLV: res = {1'b0, b >> a[4:0]}; // Step 5: Perform SRLV operation
        SRAV: res = {1'b0, $signed(b) >>> a[4:0]}; // Step 5: Perform SRAV operation
        LUI: res = {b[15:0], 16'b0}; // Step 5: Perform LUI operation
        default: res = 33'bz;        // Step 7: Default case for undefined opcodes
    endcase

    // Step 4: Assign outputs
    r = res[31:0];                // Step 4: Assign lower 32 bits of res to r
    zero = (r == 32'b0);          // Step 4: Determine zero output
    negative = r[31];             // Step 6: Determine negative output
end

endmodule