module TopModule (
    input wire d,
    input wire done_counting,
    input wire ack,
    input wire clk,        // Clock signal for state transition
    input wire reset,      // Reset signal for initializing state
    output reg B3_next,
    output reg S_next,
    output reg S1_next,
    output reg Count_next,
    output reg Wait_next,
    output reg done,
    output reg counting,
    output reg shift_ena
);

    // Parameters for one-hot encoding of states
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

    reg [9:0] current_state; // Register to hold the current state
    reg [9:0] next_state;    // Register to hold the next state

    // State update logic
    always @(posedge clk or posedge reset) begin
        if (reset)
            current_state <= S; // Initialize to state S on reset
        else
            current_state <= next_state; // Update current state on clock edge
    end

    // Combinational logic for state transition
    always @(*) begin
        // Default next state is the same as current state
        next_state = current_state;

        // Default outputs
        B3_next = 0;
        S_next = 0;
        S1_next = 0;
        Count_next = 0;
        Wait_next = 0;
        shift_ena = 0;
        counting = 0;
        done = 0;

        case (current_state)
            S: begin
                if (d) 
                    next_state = S1;
                else
                    next_state = S;
                S_next = (next_state == S);
            end

            S1: begin
                if (d) 
                    next_state = S11;
                else 
                    next_state = S;
                S1_next = (next_state == S1);
                S_next = (next_state == S);
            end

            S11: begin
                if (d)
                    next_state = S11;
                else
                    next_state = S110;
            end

            S110: begin
                if (d)
                    next_state = B0;
                else
                    next_state = S;
                S_next = (next_state == S);
            end

            B0: begin
                next_state = B1;
                shift_ena = 1;
            end

            B1: begin
                next_state = B2;
                shift_ena = 1;
            end

            B2: begin
                next_state = B3;
                shift_ena = 1;
            end

            B3: begin
                next_state = Count;
                shift_ena = 1;
                B3_next = (next_state == B3);
            end

            Count: begin
                counting = 1;
                if (done_counting)
                    next_state = Wait;
                else
                    next_state = Count;
                Count_next = (next_state == Count);
            end

            Wait: begin
                done = 1;
                if (ack)
                    next_state = S;
                else
                    next_state = Wait;
                Wait_next = (next_state == Wait);
            end
        endcase
    end

endmodule