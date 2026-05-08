module TopModule (
    input clk,    // Clock input
    input in,     // External input
    output reg out // D Flip-Flop output
);

// Internal wire to hold XOR output
wire xor_out;

// Step 3: Implement the XOR Gate Logic
// XOR gate takes 'in' and 'out' as inputs and produces 'xor_out'
assign xor_out = in ^ out;

// Fix: Initialize out to 0 to avoid initial unknown state
initial begin
    out = 0;
end

// Step 4: Implement the D Flip-Flop
// On the positive edge of 'clk', capture 'xor_out' into 'out'
always @(posedge clk) begin
    out <= xor_out;
end

endmodule