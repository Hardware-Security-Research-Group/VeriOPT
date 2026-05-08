// Step 1: Declare the module and its ports
module TopModule(
    input  clk,
    input  reset,
    output [4:0] q
);

// Step 2: Define the internal registers and wires
reg [4:0] current_state; // current state of the LFSR
reg [4:0] next_state; // next state of the LFSR

// Step 3: Implement the reset logic
// On the positive edge of the reset signal, reset the LFSR output to 1
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Reset the LFSR output to 1
        current_state <= 5'b10000; // Implementing step 3
    end else begin
        // Implement the LFSR logic
        current_state <= next_state; // Implementing step 5
    end
end

// Step 4: Implement the LFSR logic
// Shift the current state of the LFSR right by one bit
// XOR the bit at position 5 with the LSB output bit (q[0]) to produce the next value of the bit at position 5
// XOR the bit at position 3 with the LSB output bit (q[0]) to produce the next value of the bit at position 3
// The bits at positions 4, 2, and 1 shift right unchanged
always @(*) begin
    next_state[0] = current_state[4]; // Implementing step 4: shifting right
    next_state[1] = current_state[0]; // Implementing step 4: shifting right
    next_state[2] = current_state[1] ^ current_state[0]; // Implementing step 4: XOR at position 3
    next_state[3] = current_state[2]; // Implementing step 4: shifting right
    next_state[4] = current_state[3] ^ current_state[0]; // Implementing step 4: XOR at position 5
end

// Step 6: Assign the output
assign q = current_state; // Implementing step 6

endmodule