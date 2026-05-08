module TopModule (
    input clk,
    input x,
    input rst_n,  // Proper reset signal
    output z
);

// Internal registers for D flip-flops
reg xor_ff, and_ff, or_ff;

// Fix: Properly initialize the flip-flops using a reset signal
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset flip-flops to ensure they start at zero
        xor_ff <= 1'b0;
        and_ff <= 1'b0;
        or_ff <= 1'b0;
    end else begin
        // XOR gate: x XOR xor_ff
        xor_ff <= x ^ xor_ff;
        // AND gate: x AND ~and_ff
        and_ff <= x & ~and_ff;
        // OR gate: x OR ~or_ff
        or_ff <= x | ~or_ff;
    end
end

// Three-input NOR Gate
assign z = ~(xor_ff | and_ff | or_ff);

endmodule