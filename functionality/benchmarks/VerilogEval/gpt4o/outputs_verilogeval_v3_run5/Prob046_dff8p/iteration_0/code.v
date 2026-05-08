module TopModule (
    input wire clk,         // Clock signal
    input wire reset,       // Active high reset signal
    input wire [7:0] d,     // 8-bit data input
    output reg [7:0] q      // 8-bit output
);

// Step 3: Always Block for D Flip-Flops
// Use an always block that is sensitive to the negative edge of the clk signal
always @(negedge clk) begin
    // Substep 3a: Check if reset is high (active high reset condition)
    if (reset) begin
        // If reset is high, set q to 8'b00110100 (hexadecimal value 0x34)
        q <= 8'b00110100;
    end else begin
        // Substep 3b: If reset is not high, update q with the value of d
        q <= d;
    end
end

// Step 4: Output Assignment is inherently handled by the reg q, which is updated directly

endmodule