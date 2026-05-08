// Step 2: Define the TopModule with the specified input and output ports
module TopModule (
    input clk,      // Clock signal
    input L,        // Load signal
    input q_in,     // Input from previous stage or feedback loop
    input r_in,     // Input bit from r register
    output reg Q    // Output bit representing the current state of the flip-flop
);

// Step 3: Implement the Multiplexer
// Use a 2:1 multiplexer to select between r_in and q_in based on the L signal
wire mux_out;
assign mux_out = (L) ? r_in : q_in;

// Step 4: Implement the Flip-Flop
// Use a positive edge-triggered flip-flop to store the selected value from the multiplexer
always @(posedge clk) begin
    Q <= mux_out; // Update Q with the selected input on the positive edge of clk
end

endmodule