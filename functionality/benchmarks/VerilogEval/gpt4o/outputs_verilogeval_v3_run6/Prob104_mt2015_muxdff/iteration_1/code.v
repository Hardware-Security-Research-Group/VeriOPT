// Top-level module: TopModule
module TopModule (
    input clk,    // Clock input
    input L,      // Load control input
    input q_in,   // Feedback input from the flip-flop
    input r_in,   // Direct input for loading
    output reg Q  // Output of the flip-flop
);

    // Internal signal for multiplexer output
    wire mux_out;

    // Implementation Step 3: Multiplexer Logic
    // The multiplexer selects between r_in and q_in based on L
    assign mux_out = L ? r_in : q_in;

    // Fix: Initialize Q to a known value at the start of simulation
    initial begin
        Q = 1'b0;  // Initialize Q to 0 to avoid unknown state
    end

    // Implementation Step 4: Flip-Flop Logic
    // On the rising edge of clk, capture the value of mux_out in Q
    always @(posedge clk) begin
        Q <= mux_out;
    end

endmodule