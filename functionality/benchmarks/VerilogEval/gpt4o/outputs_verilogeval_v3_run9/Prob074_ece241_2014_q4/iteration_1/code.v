module TopModule (
    input clk,
    input x,
    output z
);

// Internal Registers for D flip-flops
reg ff_xor;   // Flip-flop for XOR gate
reg ff_and;   // Flip-flop for AND gate
reg ff_or;    // Flip-flop for OR gate

// Asynchronous Reset Signal
reg reset;

// Step: Initialize the reset signal
initial begin
    reset = 1;
    #1 reset = 0;  // Release reset after 1 time unit
end

// Step: D Flip-Flops Implementation with Reset
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Fix: Reset all flip-flops to 0
        ff_xor <= 0;
        ff_and <= 0;
        ff_or <= 0;
    end else begin
        // Step: XOR Gate Logic
        ff_xor <= x ^ ff_xor;  // XOR operation with x and its flip-flop output
        
        // Step: AND Gate Logic
        ff_and <= x & ~ff_and; // AND operation with x and complement of its flip-flop output
        
        // Step: OR Gate Logic
        ff_or <= x | ~ff_or;   // OR operation with x and complement of its flip-flop output
    end
end

// Step: 3-input NOR Gate Logic
assign z = ~(ff_xor | ff_and | ff_or); // NOR operation with the outputs of the three flip-flops

// Step: Final Output is assigned to z through the NOR gate

endmodule