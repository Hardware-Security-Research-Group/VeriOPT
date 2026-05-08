module TopModule (
    input clk,   // Clock input
    input ar,    // Asynchronous reset input
    input d,     // Data input
    output reg q // Output q
);

// Step 2: Register Declaration
reg q_reg;

// Step 3: Always Block for D Flip-Flop Logic
always @(posedge clk or negedge ar) begin
    // Sub-step 3a: Check asynchronous reset
    if (!ar) begin
        q_reg <= 1'b0; // Reset the output to 0 when ar is active low
    end else begin
        // Sub-step 3b: On positive edge of clk, assign d to q_reg
        q_reg <= d;
    end
end

// Step 4: Assign Output
assign q = q_reg;

endmodule