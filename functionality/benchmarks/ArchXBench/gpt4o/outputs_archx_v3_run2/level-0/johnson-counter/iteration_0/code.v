// Johnson Counter: 4-bit implementation
module johnson_counter4 (
    input clk,         // Clock input
    input rst,         // Synchronous reset (active high)
    output reg [3:0] q // Output vector representing internal state
);

// Step 2: Register Initialization
// Initialize the 4-bit register `q` to `4'b0000`
initial begin
    q = 4'b0000;
end

// Step 3 & 4: Synchronous Reset and Counter Logic
always @(posedge clk) begin
    if (rst) begin
        // On reset, set q to initial state 0000
        q <= 4'b0000;
    end else begin
        // On each rising edge of the clock, shift left and feed back inverted MSB to LSB
        q <= {q[2:0], ~q[3]};
    end
end

// Step 5: Output Assignment
// The output is directly driven by the state of the register `q`

endmodule