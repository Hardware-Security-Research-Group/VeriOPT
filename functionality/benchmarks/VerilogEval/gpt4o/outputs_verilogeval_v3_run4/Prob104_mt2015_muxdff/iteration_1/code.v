// Define the TopModule incorporating a multiplexer and a flip-flop

module TopModule (
    input clk,      // Clock signal
    input L,        // Load signal
    input q_in,     // Feedback input from the flip-flop
    input r_in,     // Input bit from r
    output reg Q    // Output of the flip-flop
);

// Step 1: Implement the multiplexer logic
// If L is high, pass r_in to the flip-flop
// If L is low, pass q_in (feedback) to the flip-flop
wire mux_out;
assign mux_out = (L) ? r_in : q_in;

// Step 2: Implement the flip-flop
// Fix: Ensure proper initialization of Q to avoid mismatches at the first operation
initial begin
    Q = 0; // Initialize Q to a known state
end

// On the positive edge of clk, store the output of the multiplexer in the flip-flop
always @(posedge clk) begin
    Q <= mux_out;
end

endmodule