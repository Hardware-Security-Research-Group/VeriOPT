module TopModule (
    input clk,
    input L,
    input q_in,
    input r_in,
    output reg Q
);

// Step 2: Implement the 2:1 Multiplexer Logic
// - The multiplexer selects between q_in and r_in based on the L signal.
wire mux_out;
assign mux_out = L ? r_in : q_in; // If L is high, select r_in; otherwise, select q_in

// Step 3: Implement the Flip-Flop Logic
// - On the positive edge of the clk, capture the value from the multiplexer output.
always @(posedge clk) begin
    // Step 4: Connect the Multiplexer Output to the Flip-Flop Input
    // - The flip-flop captures the selected input from the multiplexer.
    Q <= mux_out;
end

// Fix: Initialize Q to a known value at the start
initial begin
    Q = 0; // Set Q to a known initial value to prevent mismatch at simulation start
end

endmodule