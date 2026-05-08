// Step 1: Define the TopModule Interface
module TopModule (
    input clk,     // Clock input
    input L,       // Load control input
    input q_in,    // Input data for the flip-flop
    input r_in,    // Input data for loading
    output reg Q   // Output data from the flip-flop
);

    // Step 2: Implement the 2:1 Multiplexer Logic
    // The multiplexer chooses between r_in and q_in based on the control signal L
    wire mux_out;
    assign mux_out = L ? r_in : q_in; // Multiplexer logic

    // Step 3: Implement the Flip-Flop Logic
    // Use an always block triggered on the positive edge of clk
    always @(posedge clk) begin
        Q <= mux_out; // Assign the output of the multiplexer to Q
    end

    // Fix: Initial block to set Q to a known state
    // This ensures the flip-flop starts in a known state, preventing mismatches at the start
    initial begin
        Q = 0; // Initialize Q to 0
    end

endmodule