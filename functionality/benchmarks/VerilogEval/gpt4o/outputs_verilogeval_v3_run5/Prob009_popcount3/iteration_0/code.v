module TopModule(
    input [2:0] in,    // Step 1: Declare the input port 'in' as a 3-bit vector
    output reg [1:0] out // Step 1: Declare the output port 'out' as a 2-bit vector
);

// Step 2: Implement combinational logic to count the number of '1's in the input vector 'in'
always @(*) begin
    case (in)
        3'b000: out = 2'b00; // 0 ones
        3'b001: out = 2'b01; // 1 one
        3'b010: out = 2'b01; // 1 one
        3'b011: out = 2'b10; // 2 ones
        3'b100: out = 2'b01; // 1 one
        3'b101: out = 2'b10; // 2 ones
        3'b110: out = 2'b10; // 2 ones
        3'b111: out = 2'b11; // 3 ones
        default: out = 2'b00; // Default case, should not occur
    endcase
end

// Step 4: End module
endmodule