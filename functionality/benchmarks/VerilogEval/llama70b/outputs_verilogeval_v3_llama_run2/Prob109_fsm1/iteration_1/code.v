// Step 1: Declare the module and its ports
module TopModule(
    input  clk,
    input  areset,
    input  in,
    output out
);

// Step 2: Define the states
parameter A = 1'b0;
parameter B = 1'b1;

// Step 3: Implement the state transition logic
reg state;
always @(posedge clk or negedge areset) begin
    // Step 5: Implement the asynchronous reset
    if (!areset) begin
        // Reset to state B
        state <= B;
    end else begin
        // Step 3a: State B
        if (state == B) begin
            if (in == 1'b0) begin
                // Transition to state A
                state <= A;
            end else begin
                // Remain in state B
                state <= B;
            end
        end
        // Step 3b: State A
        else if (state == A) begin
            if (in == 1'b0) begin
                // Transition to state B
                state <= B;
            end else begin
                // Remain in state A
                state <= A;
            end
        end
    end
end

// Step 4: Implement the output logic
always @(*) begin
    // Step 4a: Output logic for state B
    if (state == B) begin
        out = 1'b1;
    end
    // Step 4b: Output logic for state A
    else if (state == A) begin
        out = 1'b0;
    end
end

endmodule