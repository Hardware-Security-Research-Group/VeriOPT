module TopModule (
    input wire d,    // Data input
    input wire ena,  // Enable input
    output reg q     // Output of the D latch
);

// Step 3: Implement the D Latch Using an Always Block
always @ (d or ena) begin
    // If enable is high, capture the value of d into q
    if (ena) begin
        q <= d;
    end
    // If enable is low, retain the current value of q (no assignment needed as it's implicit)
end

endmodule