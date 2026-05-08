module TopModule (
    input clock,
    input a,
    output reg p,
    output reg q
);

// Register to manage state transition based on input 'a'
reg toggle;

// Step 1: Initialize the Module
// Module declared with input and output ports

// Step 2: Register Declaration
// Declare internal registers 'p', 'q', and 'toggle'

// Step 3: Sequential Logic for 'p'
// Use an always block triggered on the rising edge of 'clock'
always @(posedge clock) begin
    if (a == 1'b1) begin
        // If input 'a' is 1, set 'toggle' to 1
        toggle <= 1'b1;
    end
    if (toggle == 1'b1) begin
        // If 'toggle' is set, set 'p' to 1
        p <= 1'b1;
    end else begin
        // Otherwise, set 'p' to 0
        p <= 1'b0;
    end
end

// Step 4: Sequential Logic for 'q'
// Use an always block triggered on the falling edge of 'clock'
always @(negedge clock) begin
    if (p == 1'b1) begin
        // If 'p' is 1, set 'q' to 1
        q <= 1'b1;
    end else begin
        // Otherwise, set 'q' to 0
        q <= 1'b0;
    end
    // Reset 'toggle' after updating 'q'
    toggle <= 1'b0;
end

// Step 5: Reset Condition
// Initialize 'p' and 'q' to 0 at the start
initial begin
    p <= 1'b0;
    q <= 1'b0;
    toggle <= 1'b0;
end

endmodule