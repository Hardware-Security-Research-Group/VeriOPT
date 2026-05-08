// Step 1: Module Declaration
module TopModule(
    // Input port d: a 1-bit input signal representing the data to be latched
    input d,
    // Input port ena: a 1-bit input signal representing the enable signal for the latch
    input ena,
    // Output port q: a 1-bit output signal representing the latched data
    output reg q
);

// Step 2: Internal Signal Declaration
// No internal signals are necessary for this simple D latch implementation

// Step 3: Always Block for Latch Logic
// Implement the D latch logic using an always block
always @(d or ena) begin
    // Step 4: Assign Output
    // When ena is high, assign the value of d to q
    if (ena) begin
        // Assign d to q when ena is high
        q = d;
    end else begin
        // Do nothing, q will retain its previous value
    end
end

endmodule