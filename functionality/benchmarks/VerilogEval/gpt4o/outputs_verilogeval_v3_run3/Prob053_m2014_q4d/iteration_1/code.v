module TopModule (
    input clk,    // Input clock signal
    input in,     // Input signal for XOR
    output reg out // Output signal from D flip-flop
);

    // Step 2: Instantiate the XOR gate
    wire xor_out;  // Wire to hold the XOR operation result
    assign xor_out = in ^ out; // XOR operation between 'in' and 'out'

    // Step 3: Implement the D Flip-Flop with Initialization
    initial begin
        out = 1'b0; // Fix: Initialize the output to a known value (e.g., 0) to ensure predictable initial conditions
    end

    always @(posedge clk) begin
        out <= xor_out; // On the positive edge of clk, assign XOR result to 'out'
    end

endmodule