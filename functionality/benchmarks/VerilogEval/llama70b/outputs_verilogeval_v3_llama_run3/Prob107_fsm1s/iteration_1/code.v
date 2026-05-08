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

// Step 3: Implement the state machine
// Fix: Changed the sensitivity list to only trigger on the posedge of the clock signal
always @(posedge clk) begin
    // Step 5: Implement the reset logic
    // Fix: Changed the reset condition to be synchronous, triggered only on the posedge of the clock signal
    if (reset) begin
        state <= B; // reset state to B
    end else begin
        // Step 3: Implement the state machine
        case (state)
            B: begin
                if (~in) begin
                    state <= A; // transition from B to A when in is 0
                end else begin
                    state <= B; // stay in B when in is 1
                end
            end
            A: begin
                if (~in) begin
                    state <= B; // transition from A to B when in is 0
                end else begin
                    state <= A; // stay in A when in is 1
                end
            end
        endcase
    end
end

// Step 4: Implement the output logic
// Fix: Added a reset condition to the output logic to handle the synchronous reset
always @(posedge clk) begin
    // Fix: Changed the reset condition to be synchronous, triggered only on the posedge of the clock signal
    if (reset) begin
        out <= 1'b1; // reset output to 1
    end else begin
        case (state)
            B: out <= 1'b1; // output 1 when in state B
            A: out <= 1'b0; // output 0 when in state A
        endcase
    end
end

endmodule