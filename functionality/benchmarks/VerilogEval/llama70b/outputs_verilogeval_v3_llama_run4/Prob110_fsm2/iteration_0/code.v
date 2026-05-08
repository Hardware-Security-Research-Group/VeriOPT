// Step 1: Define the parameters and states of the Moore state machine
module TopModule(
    input  clk,
    input  areset,
    input  j,
    input  k,
    output reg out
);

// Define the states of the machine: OFF and ON
parameter OFF = 1'b0;
parameter ON = 1'b1;

// Define the 1-bit register to store the current state (OFF or ON)
reg state;

// Step 2: Determine the state transition logic
// Identify the conditions for transitioning between states
always @(posedge clk or posedge areset) begin
    // Step 3: Implement the state machine using a finite state machine (FSM)
    if (areset) begin
        // Step 4: Implement the asynchronous reset
        state <= OFF;
        out <= 0;
    end else begin
        case (state)
            OFF: begin
                // From OFF to ON: j = 1
                if (j) begin
                    state <= ON;
                end else begin
                    // From OFF to OFF: j = 0
                    state <= OFF;
                end
            end
            ON: begin
                // From ON to OFF: k = 1
                if (k) begin
                    state <= OFF;
                end else begin
                    // From ON to ON: k = 0
                    state <= ON;
                end
            end
        endcase
    end
end

// Step 5: Assign the output value based on the current state
always @(*) begin
    case (state)
        OFF: out <= 0;
        ON: out <= 1;
    endcase
end

// Step 6: The module interface is already defined above
endmodule