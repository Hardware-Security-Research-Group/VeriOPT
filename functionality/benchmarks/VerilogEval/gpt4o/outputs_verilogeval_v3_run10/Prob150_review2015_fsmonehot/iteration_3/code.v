module TopModule (
    input wire clk,        // Clock input
    input wire reset,      // Active low reset input
    input wire d,
    input wire done_counting,
    input wire ack,
    input wire [9:0] state,
    output reg B3_next,
    output reg S_next,
    output reg S1_next,
    output reg Count_next,
    output reg Wait_next,
    output reg done,
    output reg counting,
    output reg shift_ena
);

    // State encoding with one-hot representation
    parameter S     = 10'b0000000001;
    parameter S1    = 10'b0000000010;
    parameter S11   = 10'b0000000100;
    parameter S110  = 10'b0000001000;
    parameter B0    = 10'b0000010000;
    parameter B1    = 10'b0000100000;
    parameter B2    = 10'b0001000000;
    parameter B3    = 10'b0010000000;
    parameter Count = 10'b0100000000;
    parameter Wait  = 10'b1000000000;

    reg [9:0] current_state;
    reg [9:0] next_state;

    // Step 1: State Transition Logic - Ensure accurate transitions based on inputs
    always @(*) begin
        case (current_state)
            S:     if (d) next_state = S1; else next_state = S;
            S1:    if (d) next_state = S11; else next_state = S;
            S11:   if (d) next_state = S11; else next_state = S110;
            S110:  if (d) next_state = B0; else next_state = S;
            B0:    next_state = B1;
            B1:    next_state = B2;
            B2:    next_state = B3;
            B3:    next_state = Count;
            Count: if (done_counting) next_state = Wait; else next_state = Count;
            Wait:  if (ack) next_state = S; else next_state = Wait;
            default: next_state = S;
        endcase
    end

    // Step 2: Output Logic - Correctly derive outputs based on current states
    always @(*) begin
        // Default outputs
        shift_ena = 0;
        counting = 0;
        done = 0;

        case (current_state)
            B0, B1, B2, B3:
                shift_ena = 1;
            Count:
                counting = 1;
            Wait:
                done = 1;
        endcase
    end

    // Step 3: Next State Output Logic - Correctly derive next state indicators
    always @(*) begin
        B3_next = (next_state == B3);
        S_next = (next_state == S);
        S1_next = (next_state == S1);
        Count_next = (next_state == Count);
        Wait_next = (next_state == Wait);
    end

    // Step 4: State Register Update with Clock and Reset
    always @(posedge clk or negedge reset) begin
        if (!reset)
            current_state <= S; // Reset to initial state
        else
            current_state <= next_state;
    end

endmodule