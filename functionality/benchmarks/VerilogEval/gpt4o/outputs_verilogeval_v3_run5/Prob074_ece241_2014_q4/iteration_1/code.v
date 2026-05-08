module TopModule (
    input clk,
    input x,
    output z
);

// Step 2: Register and Wire Declaration
reg xor_ff, and_ff, or_ff;  // D flip-flop outputs
wire xor_out, and_out, or_out;  // Gate outputs

// Step 3: Gate Implementation

// XOR gate: second input is the flip-flop's output
assign xor_out = x ^ xor_ff;

// AND gate: second input is the flip-flop's complemented output
assign and_out = x & ~and_ff;

// OR gate: second input is the flip-flop's complemented output
assign or_out = x | ~or_ff;

// Step 4: D Flip-Flops with asynchronous reset
always @(posedge clk or negedge clk) begin
    // Fix: Add asynchronous reset logic to initialize flip-flops to zero.
    if (!clk) begin
        xor_ff <= 1'b0;
        and_ff <= 1'b0;
        or_ff <= 1'b0;
    end else begin
        xor_ff <= xor_out;
        and_ff <= and_out;
        or_ff <= or_out;
    end
end

// Step 5: NOR Gate Implementation
assign z = ~(xor_ff | and_ff | or_ff);

endmodule