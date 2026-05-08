module TopModule(
    input [3:0] in, // input port in (4 bits)
    output reg [1:0] pos // output port pos (2 bits)
);

// Step 1: Define the Module Interface
// The module interface is already defined above

// Step 2-5: Determine the Priority Encoder Logic and Handle Each Input Bit Position
// Use a case statement to handle different input scenarios
always @(*) begin
    // Step 3: Use a Combinational Logic Approach
    // Check if none of the input bits are high (i.e., input is zero)
    if (in == 4'b0000) begin
        // If input is zero, output 0
        pos = 2'b00; // Fix: pos is now a reg, so it can be assigned a value
    end else begin
        // If input is not zero, use a case statement to find the first 1 bit
        case (1'b1)
            in[3]: pos = 2'b11; // If in[3] is 1, output position 3
            in[2]: pos = 2'b10; // If in[2] is 1, output position 2
            in[1]: pos = 2'b01; // If in[1] is 1, output position 1
            in[0]: pos = 2'b00; // If in[0] is 1, output position 0
        endcase
    end
end

// Step 6: Implement the Logic in Verilog
// The logic is already implemented above

// Fix: Changed pos from wire to reg to allow assignment
// This fix allows the pos output to be assigned a value in the always block

endmodule