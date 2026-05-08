module TopModule(
    input wire d,       // Step 1: Declare input ports
    input wire ena,     // Step 1: Declare input ports
    output reg q        // Step 2: Declare output port as a register to hold state
);

// Step 3: Implement D Latch Logic
always @(ena or d) begin
    // Step 4: Conditional Logic for Latch
    if (ena) begin
        q <= d; // If ena is high, latch the value of d
    end 
    // If ena is low, q retains its value (no need for else block)
end

// Step 5: Output Assignment
// Output q is directly assigned in the always block

endmodule