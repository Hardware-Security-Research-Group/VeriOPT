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
parameter JR = 6'b001000;
parameter LUI = 6'b001111;

// Module definition
module alu(
    input [31:0] a,
    input [31:0] b,
    input [5:0] aluc,
    output reg [31:0] r, // Changed to reg to allow assignment
    output reg zero, // Changed to reg to allow assignment
    output reg carry, // Changed to reg to allow assignment
    output reg negative, // Changed to reg to allow assignment
    output reg overflow, // Changed to reg to allow assignment
    output reg flag // Changed to reg to allow assignment
);

// Step 2: Declare the input and output ports
// Already done in the module definition

// Step 3: Assign the input operands to signed wires
// Step 4: Determine the flag output
// Step 5: Determine the zero output
// These steps are handled in the always block

// Step 6: Implement the always block
always @(*) begin
    // Step 7: Implement the operations
    case (aluc)
        ADD: begin
            // Step 7: Implement the ADD operation
            r = a + b;
            // Fix: calculate overflow
            overflow = ((a[31] == b[31]) && (r[31] != a[31]));
            zero = (r == 32'd0);
            carry = (r[31] == 1'b1);
            negative = (r[31] == 1'b1);
            flag = 1'b0;
        end
        ADDU: begin
            // Step 7: Implement the ADDU operation
            r = a + b;
            // Fix: calculate overflow
            overflow = ((a[31] == b[31]) && (r[31] != a[31]));
            zero = (r == 32'd0);
            carry = (r[31] == 1'b1);
            negative = (r[31] == 1'b1);
            flag = 1'b0;
        end
        SUB: begin
            // Step 7: Implement the SUB operation
            r = a - b;
            // Fix: calculate overflow
            overflow = ((a[31] != b[31]) && (r[31] == 1'b1));
            zero = (r == 32'd0);
            carry = (r[31] == 1'b1);
            negative = (r[31] == 1'b1);
            flag = 1'b0;
        end
        SUBU: begin
            // Step 7: Implement the SUBU operation
            r = a - b;
            // Fix: calculate overflow
            overflow = ((a[31] != b[31]) && (r[31] == 1'b1));
            zero = (r == 32'd0);
            carry = (r[31] == 1'b1);
            negative = (r[31] == 1'b1);
            flag = 1'b0;
        end
        AND: begin
            // Step 7: Implement the AND operation
            r = a & b;
            zero = (r == 32'd0);
            carry = 1'b0;
            negative = (r[31] == 1'b1);
            overflow = 1'b0;
            flag = 1'b0;
        end
        OR: begin
            // Step 7: Implement the OR operation
            r = a | b;
            zero = (r == 32'd0);
            carry = 1'b0;
            negative = (r[31] == 1'b1);
            overflow = 1'b0;
            flag = 1'b0;
        end
        XOR: begin
            // Step 7: Implement the XOR operation
            r = a ^ b;
            zero = (r == 32'd0);
            carry = 1'b0;
            negative = (r[31] == 1'b1);
            overflow = 1'b0;
            flag = 1'b0;
        end
        NOR: begin
            // Step 7: Implement the NOR operation
            r = ~(a | b);
            zero = (r == 32'd0);
            carry = 1'b0;
            negative = (r[31] == 1'b1);
            overflow = 1'b0;
            flag = 1'b0;
        end
        SLT: begin
            // Step 7: Implement the SLT operation
            r = (a < b);
            zero = (r == 32'd0);
            carry = 1'b0;
            negative = (r[31] == 1'b1);
            overflow = 1'b0;
            flag = (a < b);
        end
        SLTU: begin
            // Step 7: Implement the SLTU operation
            r = (a < b);
            zero = (r == 32'd0);
            carry = 1'b0;
            negative = (r[31] == 1'b1);
            overflow = 1'b0;
            flag = (a < b);
        end
        SLL: begin
            // Step 7: Implement the SLL operation
            r = a << b[4:0];
            zero = (r == 32'd0);
            carry = 1'b0;
            negative = (r[31] == 1'b1);
            overflow = 1'b0;
            flag = 1'b0;
        end
        SRL: begin
            // Step 7: Implement the SRL operation
            r = a >> b[4:0];
            zero = (r == 32'd0);
            carry = 1'b0;
            negative = (r[31] == 1'b1);
            overflow = 1'b0;
            flag = 1'b0;
        end
        SRA: begin
            // Step 7: Implement the SRA operation
            r = a >>> b[4:0];
            zero = (r == 32'd0);
            carry = 1'b0;
            negative = (r[31] == 1'b1);
            overflow = 1'b0;
            flag = 1'b0;
        end
        SLLV: begin
            // Step 7: Implement the SLLV operation
            r = a << b[4:0];
            zero = (r == 32'd0);
            carry = 1'b0;
            negative = (r[31] == 1'b1);
            overflow = 1'b0;
            flag = 1'b0;
        end
        SRLV: begin
            // Step 7: Implement the SRLV operation
            r = a >> b[4:0];
            zero = (r == 32'd0);
            carry = 1'b0;
            negative = (r[31] == 1'b1);
            overflow = 1'b0;
            flag = 1'b0;
        end
        SRAV: begin
            // Step 7: Implement the SRAV operation
            r = a >>> b[4:0];
            zero = (r == 32'd0);
            carry = 1'b0;
            negative = (r[31] == 1'b1);
            overflow = 1'b0;
            flag = 1'b0;
        end
        LUI: begin
            // Step 7: Implement the LUI operation
            r = {b[15:0], 16'd0};
            zero = (r == 32'd0);
            carry = 1'b0;
            negative = (r[31] == 1'b1);
            overflow = 1'b0;
            flag = 1'b0;
        end
        default: begin
            // Step 7: Handle unknown operation
            r = 32'd0;
            zero = 1'b1;
            carry = 1'b0;
            negative = 1'b0;
            overflow = 1'b0;
            flag = 1'b0;
            $display("Error: Unknown operation");
        end
    endcase
end

// Step 8: Assign the result to the output port
// Already done in the always block

// Step 9: Determine the carry, negative, and overflow outputs
// Fix: calculate carry and overflow
always @(*) begin
    case (aluc)
        ADD: begin
            carry = (a[31] == 1'b1 && b[31] == 1'b1 && r[31] == 1'b0);
        end
        ADDU: begin
            carry = (a[31] == 1'b1 && b[31] == 1'b1 && r[31] == 1'b0);
        end
        SUB: begin
            carry = (a[31] == 1'b0 && b[31] == 1'b1 && r[31] == 1'b1);
        end
        SUBU: begin
            carry = (a[31] == 1'b0 && b[31] == 1'b1 && r[31] == 1'b1);
        end
    endcase
end

// Fix: add error checking and handling
always @(*) begin
    if (a == 32'bx || b == 32'bx) begin
        $display("Error: Invalid input");
    end
    if (aluc == 6'bxxxxxx) begin
        $display("Error: Unknown operation");
    end
end

// Fix: implement a mechanism to handle the "reference.dat" file
// This can be done by adding a testbench module that reads the file and checks the output values
// However, since the testbench code is not provided, we will assume that it will be implemented separately

endmodule