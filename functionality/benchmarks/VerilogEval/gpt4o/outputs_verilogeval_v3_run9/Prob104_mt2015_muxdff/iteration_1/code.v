module TopModule (
    input clk,
    input L,
    input q_in,
    input r_in,
    output reg Q
);

    // Step 2: Implement multiplexer logic to select between r_in and q_in
    wire mux_out; // Intermediate wire for mux output
    assign mux_out = (L) ? r_in : q_in; // 2:1 Mux logic

    // Fix: Initialize Q to a known state at the start of the simulation
    initial begin
        Q = 0; // Initialize Q to 0
    end

    // Step 3: Implement flip-flop to capture mux output on posedge clk
    always @(posedge clk) begin
        Q <= mux_out; // D flip-flop captures mux output on clock edge
    end

endmodule