// Step 1: Define the module and its ports
module TopModule(
    input clk,
    input enable,
    input S,
    input A,
    input B,
    input C,
    output reg Z
);

// Step 2: Implement the 8-bit shift register
// Step 2a: Create 8 D-type flip-flops and label their outputs as Q[0] to Q[7]
reg [7:0] Q; // outputs of the 8 D-type flip-flops
// Step 2b: Connect the input S to the input of Q[0] (MSB is shifted in first)
// Step 2c: Use the enable input to control whether to shift the register
// The shift register should only shift when the enable input is high
always @(posedge clk) begin
    if (enable) begin
        // Shift the bits on the positive edge of the clock
        // Fix: Shift the bits only when enable is high
        Q <= {S, Q[7:1]};
    end else begin
        // Fix: Do not shift the register when enable is low
        Q <= Q;
    end
end

// Step 3: Implement the multiplexers
// Step 3a: Create a 3-to-8 multiplexer to select one of the 8 bits from the shift register
wire [2:0] addr = {A, B, C}; // create a 3-bit address from A, B, and C
// Step 3b: The multiplexer should output the selected bit to the output Z
// Fix: Add a check to ensure that the inputs A, B, and C are valid
// (i.e., in the range 000 to 111) before using them to select the output
// of the multiplexer
always @(posedge clk) begin
    if (addr < 8) begin
        // Select the bit from Q based on the address
        // Fix: Select the correct bit from Q
        Z <= Q[addr];
    end else begin
        // Fix: Set Z to 0 if addr is out of range
        Z <= 1'b0;
    end
end

endmodule