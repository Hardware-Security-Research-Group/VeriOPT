module TopModule(
    input clk,
    input reset,
    input in,
    output reg out
);

// Step 1: Define the states
reg [1:0] state; // 2 states: B (2'b00) and A (2'b01)
parameter B = 2'b00;
parameter A = 2'b01;

// Step 2: Define the state transitions
// B (out=1) --in=0--> A
// B (out=1) --in=1--> B
// A (out=0) --in=0--> B
// A (out=0) --in=1--> A

// Step 3: Implement the state machine and output logic
// Fix: Combined the state machine and output logic into a single always block
always @(posedge clk) begin
    // Step 5: Implement the reset logic
    // Fix: Reset the state and output to their initial values when reset is high
    if (reset) begin
        state <= B; // reset state to B
        out <= 1'b1; // reset output to 1
    end else begin
        // Step 3: Implement the state machine and output logic
        case (state)
            B: begin
                if (~in) begin
                    state <= A; // transition from B to A when in is 0
                end else begin
                    state <= B; // stay in B when in is 1
                end
                out <= 1'b1; // output 1 when in state B
            end
            A: begin
                if (~in) begin
                    state <= B; // transition from A to B when in is 0
                end else begin
                    state <= A; // stay in A when in is 1
                end
                out <= 1'b0; // output 0 when in state A
            end
        endcase
    end
end

endmodule