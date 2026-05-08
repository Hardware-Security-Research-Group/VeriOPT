module TopModule(
    input d,
    input ena,
    output reg q
);

// Step 1: Module Declaration
// The module TopModule is declared with input ports d and ena, and output port q.

// Step 2: Internal Signal Declaration
// No internal signals are required for this simple D latch implementation.

// Step 3: D Latch Logic Implementation
// Use an always block to describe the behavior of the D latch.
always @(*) begin
    // The latch should capture the input d when ena is high and hold the value when ena is low.
    if (ena) begin
        // When ena is high, capture the input d
        q <= d; // Step 4: Output Assignment based on D latch's internal state
    end else begin
        // When ena is low, hold the previous value
        // No need to do anything, q will retain its value
    end
end

endmodule