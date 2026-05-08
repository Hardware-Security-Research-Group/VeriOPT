// Step 1: Define the parameters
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

// Step 2: Declare the module and ports
module alu(
    input [31:0] a, // Step 2: Declare input port a
    input [31:0] b, // Step 2: Declare input port b
    input [5:0] aluc, // Step 2: Declare input port aluc
    output [31:0] r, // Step 2: Declare output port r
    output zero, // Step 2: Declare output port zero
    output carry, // Step 2: Declare output port carry
    output negative, // Step 2: Declare output port negative
    output overflow, // Step 2: Declare output port overflow
    output flag // Step 2: Declare output port flag
);

// Step 3: Define the internal wires and registers
reg [31:0] res; // Step 3: Define internal register res
reg zero_reg; // Step 3: Define internal register zero_reg
reg carry_reg; // Step 3: Define internal register carry_reg
reg negative_reg; // Step 3: Define internal register negative_reg
reg overflow_reg; // Step 3: Define internal register overflow_reg
reg flag_reg; // Step 3: Define internal register flag_reg

// Fix 1: Ensure that the result is correctly signed
// Fix 2: Handle overflow and underflow correctly
always @(*) begin // Step 4: Use always block to implement operation selection logic
    case (aluc) // Step 4: Use case statement to select operation
        // Step 4: Implement ADD operation
        ADD: begin
            res = a + b; // Step 4: Perform addition
            // Fix 3: Check for overflow
            if (a[31] == 1'b0 && b[31] == 1'b0 && res[31] == 1'b1) begin
                overflow_reg = 1'b1; // Step 4: Set overflow flag
            end else if (a[31] == 1'b1 && b[31] == 1'b1 && res[31] == 1'b0) begin
                overflow_reg = 1'b1; // Step 4: Set overflow flag
            end else begin
                overflow_reg = 1'b0; // Step 4: Clear overflow flag
            end
            zero_reg = (res == 0); // Step 4: Set zero flag
            carry_reg = (a + b > 32'hFFFFFFFF); // Step 4: Set carry flag
            negative_reg = (res[31] == 1'b1); // Step 4: Set negative flag
            flag_reg = 1'bz; // Step 4: Set flag to high-impedance
        end
        // Step 4: Implement ADDU operation
        ADDU: begin
            res = a + b; // Step 4: Perform addition
            // Fix 3: Check for overflow
            if (a[31] == 1'b0 && b[31] == 1'b0 && res[31] == 1'b1) begin
                overflow_reg = 1'b1; // Step 4: Set overflow flag
            end else if (a[31] == 1'b1 && b[31] == 1'b1 && res[31] == 1'b0) begin
                overflow_reg = 1'b1; // Step 4: Set overflow flag
            end else begin
                overflow_reg = 1'b0; // Step 4: Clear overflow flag
            end
            zero_reg = (res == 0); // Step 4: Set zero flag
            carry_reg = (a + b > 32'hFFFFFFFF); // Step 4: Set carry flag
            negative_reg = (res[31] == 1'b1); // Step 4: Set negative flag
            flag_reg = 1'bz; // Step 4: Set flag to high-impedance
        end
        // Step 4: Implement SUB operation
        SUB: begin
            res = a - b; // Step 4: Perform subtraction
            // Fix 3: Check for overflow
            if (a[31] == 1'b0 && b[31] == 1'b1 && res[31] == 1'b1) begin
                overflow_reg = 1'b1; // Step 4: Set overflow flag
            end else if (a[31] == 1'b1 && b[31] == 1'b0 && res[31] == 1'b0) begin
                overflow_reg = 1'b1; // Step 4: Set overflow flag
            end else begin
                overflow_reg = 1'b0; // Step 4: Clear overflow flag
            end
            zero_reg = (res == 0); // Step 4: Set zero flag
            carry_reg = (a < b); // Step 4: Set carry flag
            negative_reg = (res[31] == 1'b1); // Step 4: Set negative flag
            flag_reg = 1'bz; // Step 4: Set flag to high-impedance
        end
        // Step 4: Implement SUBU operation
        SUBU: begin
            res = a - b; // Step 4: Perform subtraction
            // Fix 3: Check for overflow
            if (a[31] == 1'b0 && b[31] == 1'b1 && res[31] == 1'b1) begin
                overflow_reg = 1'b1; // Step 4: Set overflow flag
            end else if (a[31] == 1'b1 && b[31] == 1'b0 && res[31] == 1'b0) begin
                overflow_reg = 1'b1; // Step 4: Set overflow flag
            end else begin
                overflow_reg = 1'b0; // Step 4: Clear overflow flag
            end
            zero_reg = (res == 0); // Step 4: Set zero flag
            carry_reg = (a < b); // Step 4: Set carry flag
            negative_reg = (res[31] == 1'b1); // Step 4: Set negative flag
            flag_reg = 1'bz; // Step 4: Set flag to high-impedance
        end
        // Step 4: Implement AND operation
        AND: begin
            res = a & b; // Step 4: Perform bitwise AND
            zero_reg = (res == 0); // Step 4: Set zero flag
            carry_reg = 1'b0; // Step 4: Set carry flag to 0
            negative_reg = (res[31] == 1'b1); // Step 4: Set negative flag
            overflow_reg = 1'b0; // Step 4: Set overflow flag to 0
            flag_reg = 1'bz; // Step 4: Set flag to high-impedance
        end
        // Step 4: Implement OR operation
        OR: begin
            res = a | b; // Step 4: Perform bitwise OR
            zero_reg = (res == 0); // Step 4: Set zero flag
            carry_reg = 1'b0; // Step 4: Set carry flag to 0
            negative_reg = (res[31] == 1'b1); // Step 4: Set negative flag
            overflow_reg = 1'b0; // Step 4: Set overflow flag to 0
            flag_reg = 1'bz; // Step 4: Set flag to high-impedance
        end
        // Step 4: Implement XOR operation
        XOR: begin
            res = a ^ b; // Step 4: Perform bitwise XOR
            zero_reg = (res == 0); // Step 4: Set zero flag
            carry_reg = 1'b0; // Step 4: Set carry flag to 0
            negative_reg = (res[31] == 1'b1); // Step 4: Set negative flag
            overflow_reg = 1'b0; // Step 4: Set overflow flag to 0
            flag_reg = 1'bz; // Step 4: Set flag to high-impedance
        end
        // Step 4: Implement NOR operation
        NOR: begin
            res = ~(a | b); // Step 4: Perform bitwise NOR
            zero_reg = (res == 0); // Step 4: Set zero flag
            carry_reg = 1'b0; // Step 4: Set carry flag to 0
            negative_reg = (res[31] == 1'b1); // Step 4: Set negative flag
            overflow_reg = 1'b0; // Step 4: Set overflow flag to 0
            flag_reg = 1'bz; // Step 4: Set flag to high-impedance
        end
        // Step 4: Implement SLT operation
        SLT: begin
            res = (a < b) ? 1 : 0; // Step 4: Perform signed less than
            zero_reg = (res == 0); // Step 4: Set zero flag
            carry_reg = 1'b0; // Step 4: Set carry flag to 0
            negative_reg = (res[31] == 1'b1); // Step 4: Set negative flag
            overflow_reg = 1'b0; // Step 4: Set overflow flag to 0
            flag_reg = (a < b) ? 1'b1 : 1'b0; // Step 4: Set flag
        end
        // Step 4: Implement SLTU operation
        SLTU: begin
            res = (a < b) ? 1 : 0; // Step 4: Perform unsigned less than
            zero_reg = (res == 0); // Step 4: Set zero flag
            carry_reg = 1'b0; // Step 4: Set carry flag to 0
            negative_reg = (res[31] == 1'b1); // Step 4: Set negative flag
            overflow_reg = 1'b0; // Step 4: Set overflow flag to 0
            flag_reg = (a < b) ? 1'b1 : 1'b0; // Step 4: Set flag
        end
        // Step 4: Implement SLL operation
        SLL: begin
            res = a << b[4:0]; // Step 4: Perform shift left logical
            zero_reg = (res == 0); // Step 4: Set zero flag
            carry_reg = 1'b0; // Step 4: Set carry flag to 0
            negative_reg = (res[31] == 1'b1); // Step 4: Set negative flag
            overflow_reg = 1'b0; // Step 4: Set overflow flag to 0
            flag_reg = 1'bz; // Step 4: Set flag to high-impedance
        end
        // Step 4: Implement SRL operation
        SRL: begin
            res = a >> b[4:0]; // Step 4: Perform shift right logical
            zero_reg = (res == 0); // Step 4: Set zero flag
            carry_reg = 1'b0; // Step 4: Set carry flag to 0
            negative_reg = (res[31] == 1'b1); // Step 4: Set negative flag
            overflow_reg = 1'b0; // Step 4: Set overflow flag to 0
            flag_reg = 1'bz; // Step 4: Set flag to high-impedance
        end
        // Step 4: Implement SRA operation
        SRA: begin
            res = a >>> b[4:0]; // Step 4: Perform shift right arithmetic
            zero_reg = (res == 0); // Step 4: Set zero flag
            carry_reg = 1'b0; // Step 4: Set carry flag to 0
            negative_reg = (res[31] == 1'b1); // Step 4: Set negative flag
            overflow_reg = 1'b0; // Step 4: Set overflow flag to 0
            flag_reg = 1'bz; // Step 4: Set flag to high-impedance
        end
        // Step 4: Implement SLLV operation
        SLLV: begin
            res = a << b; // Step 4: Perform shift left logical variable
            zero_reg = (res == 0); // Step 4: Set zero flag
            carry_reg = 1'b0; // Step 4: Set carry flag to 0
            negative_reg = (res[31] == 1'b1); // Step 4: Set negative flag
            overflow_reg = 1'b0; // Step 4: Set overflow flag to 0
            flag_reg = 1'bz; // Step 4: Set flag to high-impedance
        end
        // Step 4: Implement SRLV operation
        SRLV: begin
            res = a >> b; // Step 4: Perform shift right logical variable
            zero_reg = (res == 0); // Step 4: Set zero flag
            carry_reg = 1'b0; // Step 4: Set carry flag to 0
            negative_reg = (res[31] == 1'b1); // Step 4: Set negative flag
            overflow_reg = 1'b0; // Step 4: Set overflow flag to 0
            flag_reg = 1'bz; // Step 4: Set flag to high-impedance
        end
        // Step 4: Implement SRAV operation
        SRAV: begin
            res = a >>> b; // Step 4: Perform shift right arithmetic variable
            zero_reg = (res == 0); // Step 4: Set zero flag
            carry_reg = 1'b0; // Step 4: Set carry flag to 0
            negative_reg = (res[31] == 1'b1); // Step 4: Set negative flag
            overflow_reg = 1'b0; // Step 4: Set overflow flag to 0
            flag_reg = 1'bz; // Step 4: Set flag to high-impedance
        end
        // Step 4: Implement LUI operation
        LUI: begin
            res = {a[15:0], 16'b0}; // Step 4: Perform load upper immediate
            zero_reg = (res == 0); // Step 4: Set zero flag
            carry_reg = 1'b0; // Step 4: Set carry flag to 0
            negative_reg = (res[31] == 1'b1); // Step 4: Set negative flag
            overflow_reg = 1'b0; // Step 4: Set overflow flag to 0
            flag_reg = 1'bz; // Step 4: Set flag to high-impedance
        end
        // Step 4: Handle default case
        default: begin
            res = 32'bz; // Step 4: Set result to high-impedance
            zero_reg = 1'bz; // Step 4: Set zero flag to high-impedance
            carry_reg = 1'bz; // Step 4: Set carry flag to high-impedance
            negative_reg = 1'bz; // Step 4: Set negative flag to high-impedance
            overflow_reg = 1'bz; // Step 4: Set overflow flag to high-impedance
            flag_reg = 1'bz; // Step 4: Set flag to high-impedance
        end
    endcase
end

// Step 9: Assign the result to the output port
assign r = res; // Step 9: Assign result to output port r
assign zero = zero_reg; // Step 9: Assign zero flag to output port zero
assign carry = carry_reg; // Step 9: Assign carry flag to output port carry
assign negative = negative_reg; // Step 9: Assign negative flag to output port negative
assign overflow = overflow_reg; // Step 9: Assign overflow flag to output port overflow
assign flag = flag_reg; // Step 9: Assign flag to output port flag

endmodule