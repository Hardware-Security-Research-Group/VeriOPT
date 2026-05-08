module TopModule(
    input clk,
    input aresetn,
    input x,
    output reg z
);

// Step 1: Define the states of the Mealy-type finite state machine
parameter S0 = 2'b00; // Initial state, no sequence detected
parameter S1 = 2'b01; // Sequence "1" detected
parameter S2 = 2'b10; // Sequence "10" detected

reg [1:0] state; // current state

// Step 2: Determine the state transitions
always @(posedge clk or negedge aresetn) begin
    // Step 4: Implement the asynchronous reset
    if (!aresetn) begin
        state <= S0; // reset to initial state
    end else begin
        case (state)
            S0: begin
                if (x) begin
                    state <= S1; // transition to S1 if x = 1
                end else begin
                    state <= S0; // stay in S0 if x = 0
                end
            end
            S1: begin
                if (!x) begin
                    state <= S2; // transition to S2 if x = 0
                end else begin
                    state <= S1; // stay in S1 if x = 1
                end
            end
            S2: begin
                if (x) begin
                    state <= S1; // transition to S1 if x = 1
                end else begin
                    state <= S0; // transition to S0 if x = 0
                end
            end
        endcase
    end
end

// Step 3: Define the output logic
always @(posedge clk or negedge aresetn) begin
    if (!aresetn) begin
        z <= 0; // reset output to 0
    end else begin
        case (state)
            S0: begin
                z <= 0; // output 0 in S0
            end
            S1: begin
                z <= 0; // output 0 in S1
            end
            S2: begin
                if (x) begin
                    z <= 1; // assert output to 1 if x = 1 in S2
                end else begin
                    z <= 0; // output 0 if x = 0 in S2
                end
            end
        endcase
    end
end

// Step 5: No additional code needed, the above code implements the required functionality
endmodule