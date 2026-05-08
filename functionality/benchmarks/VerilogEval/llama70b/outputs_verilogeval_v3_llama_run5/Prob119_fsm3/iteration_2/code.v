// Step 1: Define the module interface
module TopModule(
    input  clk, // clock signal
    input  areset, // asynchronous reset signal
    input  in, // one-bit input signal
    output out // one-bit output signal
);

// Define the states of the state machine
parameter A = 2'd0;
parameter B = 2'd1;
parameter C = 2'd2;
parameter D = 2'd3;

// Step 2: Define the state machine states and transitions
reg [1:0] current_state; // current state of the state machine
reg [1:0] next_state; // next state of the state machine

// Step 3: Define the output signal
assign out = (current_state == D) ? 1'b1 : 1'b0; // output signal based on current state

// Step 4: Implement the state machine logic
always @(*) begin
    // Step 4: Implement the state transitions
    case (current_state)
        A: begin
            if (in == 1'b0) next_state = A;
            else next_state = B;
        end
        B: begin
            if (in == 1'b0) next_state = C;
            else next_state = B;
        end
        C: begin
            if (in == 1'b0) next_state = A;
            else next_state = D;
        end
        D: begin
            if (in == 1'b0) next_state = C;
            else next_state = B;
        end
    endcase
end

// Step 5: Add the asynchronous reset logic
// Fix: Changed from synchronous reset to asynchronous reset
// Fix: Added negedge areset to the sensitivity list to allow reset at any time
// Step 6: Implement the sequential logic
always @(posedge clk or negedge areset) begin
    // Fix: Check for areset inside the always block
    if (~areset) begin
        // reset the state machine to state A
        current_state <= A;
    end else begin
        // update the current state
        current_state <= next_state;
    end
end

// Fix: Initialize current_state to A to prevent undefined behavior
initial begin
    current_state = A;
end

endmodule