module TopModule (
    input clk,    // Step 1: Declare input ports
    input w,
    input R,
    input E,
    input L,
    output reg Q  // Step 1: Declare output port
);

// Step 2: Declare a register to hold the output state
// Register Q is declared as part of the output port

// Step 3: Always block for sequential logic
always @(posedge clk) begin
    // Step 4: Conditional logic for shift and load operations
    if (L) begin
        // Loading operation: If L is high, load R into Q
        Q <= R;
    end else if (E) begin
        // Shifting operation: If E is high and L is not, shift w into Q
        Q <= w;
    end
    // Step 5: Default state maintenance is implicit
    // If neither L nor E is active, Q retains its value
end

// Step 6: Output assignment is implicit
// The output Q holds the value of register Q

endmodule