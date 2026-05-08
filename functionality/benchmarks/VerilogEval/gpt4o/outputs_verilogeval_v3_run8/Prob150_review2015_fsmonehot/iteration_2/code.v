module TopModule (
    input wire d,
    input wire done_counting,
    input wire ack,
    input wire clk,              // Added clock input for state transitions
    input wire reset,            // Added reset input for initializing state
    output reg B3_next,          // Assert when next-state is B3 state
    output reg S_next,           // Assert when next-state is S state
    output reg S1_next,          // Assert when next-state is S1 state
    output reg Count_next,       // Assert when next-state is Count state
    output reg Wait_next,        // Assert when next-state is Wait state
    output reg done,             // Output logic
    output reg counting,         // Output logic
    output reg shift_ena         // Output logic
);

    // State Encoding (One-hot encoding)
    parameter S    = 10'b0000000001;
    parameter S1   = 10'b0000000010;
    parameter S11  = 10'b0000000100;
    parameter S110 = 10'b0000001000;
    parameter B0   = 10'b0000010000;
    parameter B1   = 10'b0000100000;
    parameter B2   = 10'b0001000000;
    parameter B3   = 10'b0010000000;
    parameter Count= 10'b0100000000;
    parameter Wait = 10'b1000000000;

    reg [9:0] current_state, next_state;

    // Step 2: State Transition Logic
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
            B0: next_state = B1;
            B1: next_state = B2;
            B2: next_state = B3;
            B3: next_state = Count;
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
            default: next_state = S;
        endcase
    end

    // Step 4: Always Block for State Update
    always @(posedge clk or posedge reset) begin
        if (reset)
            current_state <= S;  // Initialize to state S on reset
        else
            current_state <= next_state;  // Update current_state to next_state
    end

    // Step 3: Output Logic
    always @(*) begin
        // Reset outputs
        shift_ena = 0; // Ensure shift_ena is reset for states other than B0, B1, B2, B3
        counting = 0;  // Ensure counting is reset for states other than Count
        done = 0;      // Ensure done is reset for states other than Wait
        B3_next = 0;   // Ensure B3_next is reset for states other than B3
        S_next = 0;    // Ensure S_next is reset for states other than S
        S1_next = 0;   // Ensure S1_next is reset for states other than S1
        Count_next = 0;// Ensure Count_next is reset for states other than Count
        Wait_next = 0; // Ensure Wait_next is reset for states other than Wait

        case (current_state)
            B0, B1, B2, B3: shift_ena = 1; // Fix: Assert shift_ena for B0, B1, B2, B3
            Count: counting = 1;           // Fix: Assert counting for Count state
            Wait: done = 1;                // Fix: Assert done for Wait state
        endcase

        // Next state logic
        B3_next = (next_state == B3);
        S_next = (next_state == S);
        S1_next = (next_state == S1);
        Count_next = (next_state == Count);
        Wait_next = (next_state == Wait);
    end

endmodule