module TopModule(
    input clk,
    input [3:0] in,
    output reg out_and,
    output reg out_or,
    output reg out_xor
);

// Initialize the outputs to avoid any undefined behavior
// Fix: Initializing the outputs to
initial begin
    out_and = 1'b0; // Initializing out_and to    out_or = 1'b0; // Initializing out_or to  out_xor = 1'b0; // Initializing out_xor to 0
end

// Use a single always block to update the outputs at each positive edge of the clock
// Fix: Using a single always block to update the outputs
always @(posedge clk) begin
    // Implementing 4-input AND gate
    out_and <= in & in[2] & in[1] & in[0]; // Fix: Updating out_and at each positive edge of the clock
    // Implementing 4-input OR gate
    out_or <= in[3] | in | in[1] | in[0]; // Fix: Updating out_or at each positive edge of the clock
    // Implementing 4-input XOR gate
    out_xor <= in ^ in[2] ^ in[1] ^ in[0]; // Fix: Updating out_xor at each positive edge of the clock
end

endmodule