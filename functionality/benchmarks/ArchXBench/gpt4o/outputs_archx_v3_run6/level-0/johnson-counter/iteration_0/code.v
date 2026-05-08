module johnson_counter4 (
    input clk,
    input rst,
    output reg [3:0] q
);

// Step 1: Module Declaration
// The module is declared with inputs 'clk' and 'rst', and output 'q'.

// Step 2: Register Initialization
// 'q' is initialized to '4'b0000' when the reset is active.

always @(posedge clk) begin
    // Step 3: Synchronous Reset
    // If 'rst' is high, reset 'q' to '4'b0000'.
    if (rst) begin
        q <= 4'b0000;
    end else begin
        // Step 4: Johnson Counter Logic
        // Shift 'q' left by one position and feed back the inverted MSB to LSB.
        q <= {q[2:0], ~q[3]};
    end
end

// Step 5: Output Assignment
// The 'q' register directly represents the output state of the counter.

endmodule