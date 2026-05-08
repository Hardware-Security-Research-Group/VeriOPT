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

// Step 2: Declare wires and registers
reg [31:0] res;
reg [31:0] signed_a;
reg [31:0] signed_b;

// Step 3: Assign input operands to signed wires
// Step 3: Assign input operands to signed wires
assign signed_a = a;  // Step 3a: Assign input operand a to signed_a
assign signed_b = b;  // Step 3b: Assign input operand b to signed_b

// Step 4: Determine flag output
// This will be handled in the always block

// Step 5: Implement operations
always @(*) begin
    // Step 5: Implement operations based on aluc
    case(aluc)
        // Arithmetic operations
        ADD: res = signed_a + signed_b;  // Step 5a: Implement ADD operation
        ADDU: res = a + b;  // Step 5b: Implement ADDU operation
        SUB: res = signed_a - signed_b;  // Step 5c: Implement SUB operation
        SUBU: res = a - b;  // Step 5d: Implement SUBU operation
        
        // Logical operations
        AND: res = a & b;  // Step 5e: Implement AND operation
        OR: res = a | b;  // Step 5f: Implement OR operation
        XOR: res = a ^ b;  // Step 5g: Implement XOR operation
        NOR: res = ~(a | b);  // Step 5h: Implement NOR operation
        
        // Comparison operations
        SLT: res = (signed_a < signed_b)? 32'd1 : 32'd0;  // Step 5i: Implement SLT operation
        SLTU: res = (a < b)? 32'd1 : 32'd0;  // Step 5j: Implement SLTU operation
        
        // Shift operations
        SLL: res = a << 5'b00000;  // Step 5k: Implement SLL operation
        SRL: res = a >> 5'b00000;  // Step 5l: Implement SRL operation
        SRA: res = signed_a >>> 5'b00000;  // Step 5m: Implement SRA operation
        SLLV: res = a << b[4:0];  // Step 5n: Implement SLLV operation
        SRLV: res = a >> b[4:0];  // Step 5o: Implement SRLV operation
        SRAV: res = signed_a >>> b[4:0];  // Step 5p: Implement SRAV operation
        
        // Load Upper Immediate (LUI) operation
        LUI: res = {a[15:0], 16'd0};  // Step 5q: Implement LUI operation
        
        // Default case
        default: begin
            // Fix: Added check to handle invalid operation codes
            if(a === 32'bx || b === 32'bx) begin
                res = 32'bx;  // Step 5r: Set result to x for invalid input
            end else begin
                res = 32'bx;  // Step 5s: Set result to x for invalid operation
            end
        end
    endcase
end

// Step 6: Assign result to output port r
assign r = res;  // Step 6: Assign result to output port r

// Step 7: Determine zero output
assign zero = (res == 32'd0)? 1'b1 : 1'b0;  // Step 7: Determine zero output

// Step 8: Determine carry output
// Fix: Added check to prevent carry output for non-add/sub operations
assign carry = (aluc == ADD || aluc == ADDU)? (res[31]!= a[31]) : 1'b0;  // Step 8: Determine carry output

// Step 9: Determine negative output
assign negative = (res[31] == 1'b1)? 1'b1 : 1'b0;  // Step 9: Determine negative output

// Step 10: Determine overflow output
// Fix: Added check to prevent overflow output for non-add/sub operations
assign overflow = (aluc == ADD || aluc == SUB)? ((signed_a[31] == signed_b[31]) && (signed_a[31]!= res[31])) : 1'b0;  // Step 10: Determine overflow output

// Step 11: Determine flag output
// Fix: Changed flag output to be determined by SLT and SLTU operations only
assign flag = (aluc == SLT || aluc == SLTU)? res[0] : 1'bz;  // Step 11: Determine flag output

// Fix: Added check to handle x or z values in input operands
always @(*) begin
    if(a === 32'bx || b === 32'bx) begin
        r = 32'bx;  // Set result to x for invalid input
        zero = 1'bx;  // Set zero output to x for invalid input
        carry = 1'bx;  // Set carry output to x for invalid input
        negative = 1'bx;  // Set negative output to x for invalid input
        overflow = 1'bx;  // Set overflow output to x for invalid input
        flag = 1'bx;  // Set flag output to x for invalid input
    end
end

endmodule