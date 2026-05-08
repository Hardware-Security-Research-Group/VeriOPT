module TopModule (
    input clk,
    input x,
    input rst_n,  // New reset signal
    output z
);

// Internal registers for D flip-flops
reg xor_ff, and_ff, or_ff;

// Registers to store the outputs of gates
reg xor_out, and_out, or_out;

// Fix: Implement XOR Gate and D Flip-Flop with proper reset
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        xor_ff <= 1'b0;  // Fix: Reset xor_ff to ensure it starts at zero
    end else begin
        // XOR gate: x XOR xor_ff
        xor_out <= x ^ xor_ff;
        // D Flip-Flop for XOR output
        xor_ff <= xor_out;
    end
end

// Fix: Implement AND Gate and D Flip-Flop with proper reset
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        and_ff <= 1'b0;  // Fix: Reset and_ff to ensure it starts at zero
    end else begin
        // AND gate: x AND ~and_ff
        and_out <= x & ~and_ff;
        // D Flip-Flop for AND output
        and_ff <= and_out;
    end
end

// Fix: Implement OR Gate and D Flip-Flop with proper reset
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        or_ff <= 1'b0;  // Fix: Reset or_ff to ensure it starts at zero
    end else begin
        // OR gate: x OR ~or_ff
        or_out <= x | ~or_ff;
        // D Flip-Flop for OR output
        or_ff <= or_out;
    end
end

// Three-input NOR Gate
assign z = ~(xor_ff | and_ff | or_ff);

endmodule