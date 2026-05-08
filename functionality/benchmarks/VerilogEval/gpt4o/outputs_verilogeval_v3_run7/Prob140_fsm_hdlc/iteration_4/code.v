module TopModule (
    input clk,
    input reset,
    input in,
    output reg disc,
    output reg flag,
    output reg err
);

// Step 1: State Declaration
parameter S0 = 3'b000; // Initial state, no consecutive 1s
parameter S1 = 3'b001; // 1 consecutive 1
parameter S2 = 3'b010; // 2 consecutive 1s
parameter S3 = 3'b011; // 3 consecutive 1s
parameter S4 = 3'b100; // 4 consecutive 1s
parameter S5 = 3'b101; // 5 consecutive 1s
parameter S6 = 3'b110; // 6 consecutive 1s
parameter S7 = 3'b111; // 7 or more consecutive 1s (error)

reg [2:0] state, next_state;

// Step 2: State Transition Logic
always @(posedge clk) begin
    if (reset) begin
        state <= S0; // Reset to initial state
    end else begin
        state <= next_state; // Transition to the next state
    end
end

// Step 3: Next State Logic
always @(*) begin
    case (state)
        S0: next_state = in ? S1 : S0;
        S1: next_state = in ? S2 : S0;
        S2: next_state = in ? S3 : S0;
        S3: next_state = in ? S4 : S0;
        S4: next_state = in ? S5 : S0;
        S5: next_state = in ? S6 : S0;
        S6: next_state = in ? S7 : S0; // Transition to S7 on seventh 1
        S7: next_state = in ? S7 : S0; // Stay in S7, reset on 0
        default: next_state = S0;
    endcase
end

// Step 4: Output Logic - Further Adjustments
always @(posedge clk) begin
    if (reset) begin
        disc <= 0;
        flag <= 0;
        err <= 0;
    end else begin
        // Default output values
        disc <= 0;
        flag <= 0;
        err <= 0;

        case (state)
            S5: if (in == 0) disc <= 1; // 0111110: discard
            S6: if (in == 0) flag <= 1; // 01111110: flag
            S7: if (state == S7) err <= 1; // Ensure err is asserted in S7
        endcase

        // Reset err when leaving S7
        if (state == S7 && next_state == S0) begin
            err <= 0;
        end
    end
end

endmodule