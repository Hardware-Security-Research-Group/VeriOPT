module TopModule (
    input wire clk,         // Clock signal for synchronous updates
    input wire reset_n,     // Active low reset signal
    input wire d,
    input wire done_counting,
    input wire ack,
    input wire [9:0] state, // State input for compatibility (not used internally)
    output reg B3_next,
    output reg S_next,
    output reg S1_next,
    output reg Count_next,
    output reg Wait_next,
    output reg done,
    output reg counting,
    output reg shift_ena
);

    // Step 1: Define state parameters using one-hot encoding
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

    reg [9:0] current_state;  // Register for current state
    reg [9:0] next_state;     // Register for next state logic

    // Step 3: State Transition Logic
    always @(*) begin
        case (current_state)
            S: begin
                if (d == 0)
                    next_state = S;
                else
                    next_state = S1;
            end
            S1: begin
                if (d == 0)
                    next_state = S;
                else
                    next_state = S11;
            end
            S11: begin
                if (d == 0)
                    next_state = S110;
                else
                    next_state = S11;
            end
            S110: begin
                if (d == 0)
                    next_state = S;
                else
                    next_state = B0;
            end
            B0: begin
                next_state = B1;
            end
            B1: begin
                next_state = B2;
            end
            B2: begin
                next_state = B3;
            end
            B3: begin
                next_state = Count;
            end
            Count: begin
                if (done_counting == 0)
                    next_state = Count;
                else
                    next_state = Wait;
            end
            Wait: begin
                if (ack == 0)
                    next_state = Wait;
                else
                    next_state = S;
            end
            default: begin
                next_state = S;
            end
        endcase
    end

    // Step 4: Output Logic based on current state
    always @(*) begin
        // Default values
        shift_ena = 0;
        counting = 0;
        done = 0;

        // Set outputs based on current state
        case (current_state)
            B0, B1, B2, B3: shift_ena = 1;
            Count: counting = 1;
            Wait: done = 1;
        endcase
    end

    // Step 5: Next-State Logic Signals
    always @(*) begin
        B3_next = (next_state == B3);
        S_next = (next_state == S);
        S1_next = (next_state == S1);
        Count_next = (next_state == Count);
        Wait_next = (next_state == Wait);
    end

    // Step 6: State Register Update (Sequential Logic)
    always @(posedge clk or negedge reset_n) begin
        if (!reset_n)          // Proper reset logic
            current_state <= S; // Initialize to S state
        else
            current_state <= next_state;
    end

endmodule