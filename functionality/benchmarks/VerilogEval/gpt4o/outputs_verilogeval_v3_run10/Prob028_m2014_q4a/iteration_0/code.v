module TopModule (
    input wire d,      // Input data signal
    input wire ena,    // Enable signal
    output reg q       // Output signal
);

// Step 2: Define the D latch logic
always @ (ena or d) begin
    // Step 2b: Implement D latch logic
    if (ena) begin
        // If ena is high, latch the value of d to q
        q <= d;
    end
    // If ena is low, retain the previous value of q
    // No explicit action needed as q retains its value
end

endmodule