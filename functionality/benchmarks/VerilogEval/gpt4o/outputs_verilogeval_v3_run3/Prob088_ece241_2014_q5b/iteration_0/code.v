module TopModule (
    input clk,
    input areset,
    input x,
    output reg z
);

    // Declare states using one-hot encoding
    reg state_A, state_B;
    reg next_state_A, next_state_B;

    // State Encoding (One-hot): 
    // State A: state_A = 1, state_B = 0
    // State B: state_A = 0, state_B = 1

    // State Transition Logic
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // On reset, go to state A
            state_A <= 1'b1;
            state_B <= 1'b0;
        end else begin
            // Update current state with next state
            state_A <= next_state_A;
            state_B <= next_state_B;
        end
    end

    // Next State Logic
    always @(*) begin
        // Default next states
        next_state_A = state_A;
        next_state_B = state_B;

        // Output Logic based on current state and input x
        if (state_A) begin
            // State A transitions
            if (x == 1) begin
                next_state_A = 1'b0;
                next_state_B = 1'b1;
                z = 1'b1; // Output z = 1
            end else begin
                z = 1'b0; // Output z = 0
            end
        end else if (state_B) begin
            // State B transitions
            if (x == 1) begin
                z = 1'b0; // Output z = 0
            end else begin
                z = 1'b1; // Output z = 1
            end
            next_state_A = 1'b0;
            next_state_B = 1'b1;
        end
    end

endmodule