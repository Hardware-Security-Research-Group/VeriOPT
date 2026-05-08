// Step 1: Declare the module TopModule
module TopModule(
    input clk,
    input in,
    output reg out
);

// Step 2: Implement the XOR gate
// The XOR gate will have two inputs: 'in' and 'out' (the output of the flip-flop)
wire xor_out;
assign xor_out = in ^ out; // Perform a bitwise XOR operation on its two inputs

// Step 3: Implement the D flip-flop
// The D flip-flop will be positive edge triggered by the 'clk' signal
// The input of the D flip-flop will be the output of the XOR gate
// The output of the D flip-flop will be connected to the 'out' port and one of the inputs of the XOR gate
always @(posedge clk) begin
    // Step 4: Define the logic for the D flip-flop
    // The D flip-flop will capture its input on the positive edge of the clock and drive its output accordingly
    out <= xor_out; // Capture the output of the XOR gate on the positive edge of the clock
end

endmodule