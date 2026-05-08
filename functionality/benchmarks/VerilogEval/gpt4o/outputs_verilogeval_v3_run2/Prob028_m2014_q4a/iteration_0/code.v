module TopModule (
    input d,     // Data input
    input ena,   // Enable input
    output reg q // Output of the D latch
);

// Step 2: Internal Logic Using an Always Block
always @(*) begin
    // 2a: If enable is high, update q with the value of d
    if (ena) begin
        q <= d;
    end
    // 2b: If enable is low, maintain the current value of q
    // No need to explicitly write anything for this case,
    // as the latch naturally holds its value when ena is low.
end

endmodule