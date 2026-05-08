module TopModule(
    input clk,
    input reset,
    input in,
    output reg out
);

// Step 1: Define the states
parameter B = 1'b0;
parameter A = 1'b1;

// Step 2: Define the state register
reg state;

// Step 3: Implement the state transition logic
always @(posedge clk) begin
    // Step 6: Implement reset logic
    if (reset) begin
        // Step 6: Reset state to B when reset is high, this is a synchronous reset
        // Fix: Changed the sensitivity list from @(posedge clk or posedge reset) to @(posedge clk)
        // to ensure that the reset is triggered on the positive edge of the clock
        state <= B;
    end else begin
        // Step 4: Implement state transition logic
        case (state)
            B: begin
                if (!in) begin
                    // Step 4: Implement state transition from B to A when in is 0
                    state <= A;
                end else begin
                    // Step 4: Implement state transition from B to B when in is 1
                    state <= B;
                end
            end
            A: begin
                if (!in) begin
                    // Step 4: Implement state transition from A to B when in is 0
                    state <= B;
                end else begin
                    // Step 4: Implement state transition from A to A when in is 1
                    state <= A;
                end
            end
        endcase
    end
end

// Step 5: Implement output logic
always @(*) begin
    // Step 5: Assign output out based on current state
    case (state)
        B: begin
            // Step 5: Assign output out to 1 when state is B
            out = 1'b1;
        end
        A: begin
            // Step 5: Assign output out to 0 when state is A
            out = 1'b0;
        end
    endcase
end

// Step 7: Instantiate the module (implicitly covered by module definition)

endmodule