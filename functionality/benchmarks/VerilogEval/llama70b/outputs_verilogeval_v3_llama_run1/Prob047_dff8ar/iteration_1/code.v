module TopModule(
    input clk,
    input areset,
    input [7:0] d,
    output [7:0] q
);

// Implementation Step 1: Module Declaration
// Declare the module TopModule with the specified input and output ports

// Implementation Step 2: Internal Signals and Registers
// Declare 8 internal registers (D flip-flops) to store the output data
reg [7:0] q_reg;

// Implementation Step 3: D Flip-Flop Implementation
// Implement 8 D flip-flops using always blocks sensitive to the positive edge of the clock signal clk
// Fix: Use a separate always block for the reset logic to ensure asynchronous reset
// Fix: Reset the output to 0 immediately when the areset signal goes low
always @(negedge areset) begin
    // Reset logic: reset all D flip-flops to 0 when the areset signal is active (low)
    q_reg <= 8'd0;
end

// Fix: Use a separate always block for the clocked logic
always @(posedge clk) begin
    // Update the output of each D flip-flop on the positive edge of the clock signal clk
    // Fix: Update q_reg only when areset is high (not active)
    if (areset) begin
        q_reg <= d;
    end
end

// Implementation Step 4: Output Assignment
// Assign the output q to the internal registers (D flip-flops)
assign q = q_reg;

endmodule