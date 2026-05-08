module TopModule(
    input clk,
    input L,
    input q_in,
    input r_in,
    output reg Q
);

// Step 1: Define the Module Interface (already done above)

// Step 2: Declare Internal Signals and Variables
// Use a 3-bit vector for Q to match the original logic
reg [2:0] Q_int; // Declare a 3-bit vector for Q

// Step 3: Implement the Flip-Flop Logic
// Implement the flip-flop logic based on the original logic
always @(posedge clk) begin
  // Step 4: Update the flip-flop value based on L
  if (L) begin
    // If L is asserted, load r_in into the most significant bit of Q
    // and reset the other two bits to 0
    // Fix: Use q_in as the input to the flip-flop when L is not asserted
    Q_int <= {r_in, 2'b00}; 
  end else begin
    // If L is not asserted, update the flip-flop value based on the current value of Q
    // and the q_in signal
    // Fix: Use q_in as the input to the flip-flop
    Q_int <= {q_in, Q_int[1:0]}; 
  end
end

// Step 5: Assign the Output Signal
// Output the least significant bit of Q
assign Q = Q_int[0]; // Assign the output signal Q

endmodule