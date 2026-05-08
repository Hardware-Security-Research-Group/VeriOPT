module TopModule(
    input clk,
    input L,
    input q_in,
    input r_in,
    output reg Q
);

// Step 1: Define the Module Interface (already done above)

// Step 2: Declare Internal Signals and Variables
reg q; // Declare a flip-flop to store the output value

// Step 3: Implement the 2:1 Multiplexer Logic
// If L is asserted, select the input signal r_in, otherwise select the output of the flip-flop q
wire mux_out; // Declare a wire for the output of the 2:1 multiplexer
assign mux_out = L ? r_in : q_in; // Implement the 2:1 multiplexer logic

// Step 4: Implement the Flip-Flop Logic
// On the positive edge of the clock signal clk, update the flip-flop value based on the output of the 2:1 multiplexer
always @(posedge clk) begin
    // Step 4: Update the flip-flop value based on the output of the 2:1 multiplexer
    q <= mux_out;
end

// Step 5: Assign the Output Signal
// Assign the output signal Q to the output of the flip-flop q
assign Q = q; // Assign the output signal Q

endmodule