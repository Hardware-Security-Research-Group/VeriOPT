module TopModule (
    input clk,   // Clock input
    input j,     // J input
    input k,     // K input
    output reg Q // Q output, declared as a register to hold state
);

// Step 3: Always block for Flip-Flop Logic
always @(posedge clk) begin
    // Step 4: JK Flip-Flop Logic
    if (j == 0 && k == 0) begin
        // Maintain current state: Q remains unchanged
        Q <= Q;
    end else if (j == 0 && k == 1) begin
        // Reset state: Q becomes 0
        Q <= 0;
    end else if (j == 1 && k == 0) begin
        // Set state: Q becomes 1
        Q <= 1;
    end else if (j == 1 && k == 1) begin
        // Toggle state: Q becomes ~Q
        Q <= ~Q;
    end
end

endmodule