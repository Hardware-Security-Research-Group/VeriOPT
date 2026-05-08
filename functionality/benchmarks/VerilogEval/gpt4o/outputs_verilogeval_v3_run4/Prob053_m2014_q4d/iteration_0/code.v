module TopModule (
    input clk,   // Step 1b: Define the clock input
    input in,    // Step 1b: Define the input to the XOR gate
    output reg out // Step 1b: Define the output of the D flip-flop
);

    // Step 2: Instantiate the XOR gate
    wire xor_out; // Intermediate wire to hold XOR gate output
    assign xor_out = in ^ out; // Step 2a: XOR gate takes 'in' and 'out'

    // Step 3: Instantiate the D Flip-Flop
    always @(posedge clk) begin // Step 3a: Trigger on the positive edge of clk
        out <= xor_out; // Step 3b: Assign XOR output to 'out'
    end

    // Connections:
    // Step 4a: XOR gate output (xor_out) feeds into D input of the flip-flop
    // Step 4b: Flip-flop output (out) serves as one of the inputs to the XOR gate

endmodule