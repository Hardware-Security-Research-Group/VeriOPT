module TopModule(
    input  clk,
    input  d,
    output reg q
);

// Step 1: Understand the behavior of a dual-edge triggered flip-flop
// We will use an internal signal to store the current state of the flip-flop
reg internal_state;

// Step 2: Determine the internal signals and variables needed
// We will need a signal to indicate whether the current edge is a rising or falling edge
reg clk_prev;  // to store the previous clock value

// Step 3: Create a clock edge detector
// We will detect the rising and falling edges of the clock signal
always @(posedge clk or negedge clk) begin
    // Step 4: Implement the dual-edge triggered flip-flop logic
    // On the rising edge of the clock, update the internal state with the input data
    if (clk == 1'b1) begin
        internal_state <= d;
    end
    // On the falling edge of the clock, update the internal state with the input data
    else begin
        internal_state <= d;
    end
    
    // Store the current clock value for the next clock cycle
    clk_prev <= clk;
end

// Step 5: Assign the output of the flip-flop
// Assign the internal state to the output port q
always @(internal_state) begin
    q <= internal_state;
end

// Step 6: Handle the case when the clock is not changing
// When the clock is not changing (i.e., it's steady high or low), the flip-flop should not change its state
// This is already handled in the always block above, as the internal_state will only be updated on clock edges

// Initialize the internal_state and clk_prev on reset
initial begin
    internal_state = 1'b0;
    clk_prev = 1'b0;
end

endmodule