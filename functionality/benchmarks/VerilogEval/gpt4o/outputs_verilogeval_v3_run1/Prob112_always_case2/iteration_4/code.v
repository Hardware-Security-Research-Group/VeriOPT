module TopModule (
    input [3:0] in,  // 4-bit input
    output reg [1:0] pos  // 2-bit output for position
);

// Re-evaluate the Priority Encoder Logic using if-else statements
always @(*) begin
    // Initialize pos to a known state (Fix: Initialization)
    pos = 2'b00;

    // Check each bit starting from the highest order to ensure priority
    if (in[3]) begin
        pos = 2'b11;  // Fix: If in[3] is high, pos = 3
    end else if (in[2]) begin
        pos = 2'b10;  // Fix: If in[2] is high, pos = 2
    end else if (in[1]) begin
        pos = 2'b01;  // Fix: If in[1] is high, pos = 1
    end else if (in[0]) begin
        pos = 2'b00;  // Fix: If in[0] is high, pos = 0
    end else begin
        pos = 2'b00;  // Explicitly handle zero input by setting pos to 0
    end
end

endmodule