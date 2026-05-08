module TopModule(
    input clk,
    input a,
    input b,
    output reg q,
    output reg state
);

// Step 2: State Declaration
// Declare register for state to hold the flip-flop state
reg next_state;

// Step 3: State Update Logic
// Always block to update the state on the positive edge of the clock
always @(posedge clk) begin
    state <= next_state;
end

// Step 4: Output Logic for q
// Always block to implement the logic for q based on inputs and the state
always @(posedge clk) begin
    if (b == 1 && state == 0) begin
        q <= 1;
    end else if (a == 1 && b == 1) begin
        q <= 0;
    end else begin
        q <= q; // Maintain current value
    end
end

// Step 5: Logic to determine the next state based on current q
always @(*) begin
    next_state = q;
end

endmodule