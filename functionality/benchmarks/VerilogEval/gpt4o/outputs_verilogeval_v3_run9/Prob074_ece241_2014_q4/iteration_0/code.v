module TopModule (
    input clk,
    input x,
    output z
);

// Step 2: Internal Registers
reg ff_xor;   // Flip-flop for XOR gate
reg ff_and;   // Flip-flop for AND gate
reg ff_or;    // Flip-flop for OR gate

// Step 3: D Flip-Flops Implementation
always @(posedge clk) begin
    // Step 4: XOR Gate Logic
    ff_xor <= x ^ ff_xor;  // XOR operation with x and its flip-flop output
    
    // Step 5: AND Gate Logic
    ff_and <= x & ~ff_and; // AND operation with x and complement of its flip-flop output
    
    // Step 6: OR Gate Logic
    ff_or <= x | ~ff_or;   // OR operation with x and complement of its flip-flop output
end

// Step 7: 3-input NOR Gate Logic
assign z = ~(ff_xor | ff_and | ff_or); // NOR operation with the outputs of the three flip-flops

// Step 8: Final Output is assigned to z through the NOR gate

endmodule