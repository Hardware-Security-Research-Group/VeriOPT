module counter_12 (
    input rst_n,
    input clk,
    input valid_count,
    output reg [3:0] out
);

// Step 1: Module Declaration
// The module counter_12 is declared with the specified input and output ports.

// Step 2: Reset Logic
// Implement the reset logic to reset the counter to 0 when the rst_n signal is active.
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // If rst_n is 0, reset the counter to 0.
        out <= 4'b0000;
    end else if (valid_count) begin
        // Step 3: Counting Logic
        // If valid_count is 1, increment the counter.
        if (out == 4'd11) begin
            // If the current count value is equal to 4'd11, wrap around and reset to 0.
            out <= 4'b0000;
        end else begin
            // Otherwise, increment the counter by 1.
            out <= out + 1;
        end
    end
end

// Step 4: Output Register
// The output register out is already declared in the module declaration.

// Step 5: Always Block
// The always block is used to implement the counting logic and reset logic.
// The always block is sensitive to the positive edge of the clk signal and the negative edge of the rst_n signal.

endmodule