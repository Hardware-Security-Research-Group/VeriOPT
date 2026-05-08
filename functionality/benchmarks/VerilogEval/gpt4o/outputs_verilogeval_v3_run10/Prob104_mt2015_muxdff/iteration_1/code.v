// TopModule implements a single bit of the functionality of full_module
module TopModule (
    input clk,     // Clock signal
    input L,       // Load signal
    input q_in,    // Input connected to the current state of q
    input r_in,    // Input connected to the value of r
    output Q       // Output of the flip-flop
);

    // Internal wire to connect multiplexer to flip-flop
    wire mux_out;

    // Step 2: Implement 2:1 Multiplexer
    // The multiplexer chooses between r_in and q_in based on the value of L
    assign mux_out = L ? r_in : q_in; // If L is high, choose r_in, else choose q_in

    // Step 3: Implement Flip-Flop
    // Positive-edge triggered flip-flop to capture the mux output
    reg Q_reg;

    // Fix: Initialize the flip-flop to a known state
    initial begin
        Q_reg = 0; // Initialize Q_reg to 0 to match reference model conditions
    end

    always @(posedge clk) begin
        Q_reg <= mux_out; // Capture the output of the multiplexer at every positive edge of the clock
    end

    // Step 5: Final output
    // Connect the flip-flop output to the module's output
    assign Q = Q_reg; // Output of the flip-flop is assigned to Q

endmodule