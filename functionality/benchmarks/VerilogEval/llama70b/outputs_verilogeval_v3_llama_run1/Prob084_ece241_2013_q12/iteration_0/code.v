// Step 1: Define the module and its ports
module TopModule(
    input clk,
    input enable,
    input S,
    input A,
    input B,
    input C,
    output Z
);

// Step 2: Implement the 8-bit shift register
reg [7:0] Q; // outputs of the 8 D-type flip-flops
// Step 2a: Connect the input S to the input of Q[0] (MSB is shifted in first)
// Step 2b: Use the enable input to control whether to shift the register
always @(posedge clk) begin
    if (enable) begin
        Q <= {S, Q[7:1]}; // shift the bits on the positive edge of the clock
    end
end

// Step 3: Implement the multiplexers
// Step 3a: Create a 3-to-8 multiplexer to select one of the 8 bits from the shift register
// Step 3b: The multiplexer should output the selected bit to the output Z
// Step 3c: The multiplexer should be controlled by the inputs A, B, and C
wire [2:0] addr = {A, B, C}; // create a 3-bit address from A, B, and C
assign Z = Q[addr]; // select the bit from Q based on the address

endmodule