module TopModule(
    input clk,
    input areset,
    input in,
    output reg out
);

// Step 1: Define the states and state transitions
parameter B = 1'b0;
parameter A = 1'b1;

// Step 2: Declare the module and its ports
// (already done in the module declaration)

// Step 3: Define the internal registers and wires
reg state; // current state

// Step 4: Implement the asynchronous reset logic
// and state transition logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Fix: Reset state to B when areset is high
        state <= B;
    end else begin
        // Step 5: Implement the state transition logic
        case (state)
            B: begin
                if (in) begin
                    state <= B;
                end else begin
                    state <= A;
                end
            end
            A: begin
                if (in) begin
                    state <= A;
                end else begin
                    state <= B;
                end
            end
        endcase
    end
end

// Step 6: Implement the output logic
always @(posedge clk or posedge areset) begin // Fix: Add posedge areset to the sensitivity list
    if (areset) begin
        // Fix: Reset out to B when areset is high
        out <= B;
    end else begin
        // Assign the output value based on the current state
        case (state)
            B: out <= 1'b1;
            A: out <= 1'b0;
        endcase
    end
end

endmodule