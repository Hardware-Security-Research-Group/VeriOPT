module TopModule (
    input d,     // Input data signal for the D latch
    input ena,   // Enable signal for the D latch
    output reg q // Output of the D latch
);

// Step 3: Always Block for D Latch Logic
// Implementing the D latch using an always block sensitive to the enable signal
always @ (ena) begin
    // Check if the enable signal is high
    if (ena) begin
        // When enable is high, latch the input data to output
        q <= d;
    end
    // No else statement needed as the latch holds the previous value when ena is low
end

endmodule