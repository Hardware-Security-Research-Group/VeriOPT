module TopModule (
    input  d,     // Input data signal
    input  ena,   // Enable signal
    output reg q  // Output signal, using a register to store the latch state
);

// Step 3 & 4: Implement the always block for D latch logic
always @(*) begin
    if (ena)      // Check if enable is high
        q = d;    // If enable is high, update q with the value of d
    // If enable is low, retain the current value of q (do nothing)
end

endmodule