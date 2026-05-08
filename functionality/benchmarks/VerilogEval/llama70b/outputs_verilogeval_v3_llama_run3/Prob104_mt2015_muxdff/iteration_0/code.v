// Step 1: Define the Module Interface
module TopModule(
    input clk, // input clock signal
    input L, // input load signal
    input q_in, // input to the flip-flop
    input r_in, // input to the multiplexer
    output reg Q // output of the flip-flop
);

// Step 2: Determine the Flip-Flop Logic
// The flip-flop should be able to load the value of r_in when L is asserted
// Otherwise, it should hold its previous value
reg q; // internal flip-flop

// Step 3: Implement the 2:1 Multiplexer Logic
// The 2:1 multiplexer should select between q_in and r_in based on the value of L
// When L is asserted, the multiplexer should select r_in
// Otherwise, it should select q_in
always @(posedge clk) begin
    // Step 4: Combine the Flip-Flop and Multiplexer Logic
    // The output of the multiplexer should be connected to the input of the flip-flop
    if (L) begin
        // If L is asserted, load the value of r_in into the flip-flop
        q <= r_in;
    end else begin
        // If L is not asserted, the flip-flop should hold its previous value
        // But since we need to implement the logic of q[1] ^ q[2], q[0], q[2] 
        // we cannot directly use q_in. Instead, we will use the previous value of q.
        q <= q_in;
    end
    
    // Assign the output of the flip-flop to Q
    Q <= q;
end

endmodule