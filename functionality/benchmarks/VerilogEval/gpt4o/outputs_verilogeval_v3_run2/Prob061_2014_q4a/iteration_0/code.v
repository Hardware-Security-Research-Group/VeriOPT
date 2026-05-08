module TopModule (
    input clk,
    input w,
    input R,
    input E,
    input L,
    output reg Q
);

// Step 2: Register Declaration
// Declare a register Q to store the output state of the shift register stage
reg Q;

// Step 3: Always Block for Sequential Logic
// Implement an always block that is sensitive to the positive edge of the clk signal
always @(posedge clk) begin
    // Step 4: Load and Shift Logic
    if (L) begin
        // Load Logic: If L is high, load the value of R into Q
        Q <= R;
    end else if (E) begin
        // Shift Logic: If E is high, shift the value of w into Q
        Q <= w;
    end
    // Hold State: If neither load nor shift conditions are met, maintain the current state of Q
    // This is inherently handled as no assignment is made in this case
end

// Step 5: Output Assignment
// The output port Q is directly assigned from the register Q
// This is already implicitly handled by the output reg declaration

endmodule