module TopModule (
    input clk,     // Clock signal
    input L,       // Load signal
    input q_in,    // Input from previous logic
    input r_in,    // Input to be loaded
    output Q       // Output from the flip-flop
);

    // Step 2: Implement the 2:1 multiplexer logic
    // mux_out selects between r_in and q_in based on L
    wire mux_out;
    assign mux_out = L ? r_in : q_in;  // If L is high, select r_in; otherwise, select q_in

    // Step 3: Implement the flip-flop
    reg Q_reg;  // Register to hold the output value
    always @(posedge clk) begin
        Q_reg <= mux_out;  // Capture the output of the multiplexer on the rising edge of clk
    end

    // Step 4: Connect the flip-flop output to the module output
    assign Q = Q_reg;  // Assign the registered value to the output Q

endmodule