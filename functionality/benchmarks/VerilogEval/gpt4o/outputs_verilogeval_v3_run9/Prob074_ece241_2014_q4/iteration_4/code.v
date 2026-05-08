module TopModule (
    input clk,
    input reset,  // Ensure reset is correctly synchronized with the testbench
    input x,
    output z
);

// Internal Registers for D flip-flops
reg ff_xor;   // Flip-flop for XOR gate
reg ff_and;   // Flip-flop for AND gate
reg ff_or;    // Flip-flop for OR gate

// D Flip-Flops Implementation with External Reset
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Fix: Reset all flip-flops to 0 using external reset
        ff_xor <= 0;
        ff_and <= 0;
        ff_or <= 0;
    end else begin
        // Fix: XOR Gate Logic
        ff_xor <= x ^ ff_xor;  // XOR operation with x and its flip-flop output
        
        // Fix: AND Gate Logic
        ff_and <= x & ~ff_and; // AND operation with x and complement of its flip-flop output
        
        // Fix: OR Gate Logic
        ff_or <= x | ~ff_or;   // OR operation with x and complement of its flip-flop output
    end
end

// Fix: 3-input NOR Gate Logic
assign z = ~(ff_xor | ff_and | ff_or); // NOR operation with the outputs of the three flip-flops

endmodule