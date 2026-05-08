module TopModule (
    input d,     // Input data signal for the D latch
    input ena,   // Enable signal for the D latch
    output reg q // Output of the D latch
);

// Step 3: Always Block for D Latch Logic
// Fix: Updated the sensitivity list to be sensitive to both d and ena
always @ (d or ena) begin
    // Check if the enable signal is high
    if (ena) begin
        // When enable is high, latch the input data to output
        q <= d;
    end
    // When enable is low, the latch should hold the previous value of q
    // This is inherently handled by not changing q when ena is low
end

endmodule