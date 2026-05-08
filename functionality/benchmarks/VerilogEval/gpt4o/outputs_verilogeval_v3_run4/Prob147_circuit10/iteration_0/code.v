module TopModule(
    input clk,
    input a,
    input b,
    output reg q,
    output reg state
);

// Step 2: Declare Internal Registers
// Register 'state' to store the current state of the flip-flop
// Register 'q' for output logic
reg next_state;

// Step 3: Implement the Sequential Logic
// Always block for state update on the positive edge of the clock
always @(posedge clk) begin
    // Update state on every positive clock edge
    state <= next_state;
end

// Step 4: Implement the Combinational Logic for 'q'
// Determine the logic for next state and 'q' based on inputs 'a' and 'b'
always @(*) begin
    // Default assignments
    next_state = state;
    q = 0;

    // Logic based on waveform analysis
    if (a == 0 && b == 0) begin
        next_state = 0;
        q = 0;
    end else if (a == 0 && b == 1) begin
        next_state = 1;
        q = 1;
    end else if (a == 1 && b == 0) begin
        next_state = 1;
        q = 1;
    end else if (a == 1 && b == 1) begin
        next_state = state;
        q = (state == 0) ? 0 : 1;
    end
end

endmodule