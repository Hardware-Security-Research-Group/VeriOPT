module TopModule (
    input wire d,
    input wire done_counting,
    input wire ack,
    input wire clk,              // Added clock input for state transitions
    input wire reset,            // Added reset input for initializing state
    input wire [9:0] state,      // 10-bit state input
    output wire B3_next,         // Assert when next-state is B3 state
    output wire S_next,          // Assert when next-state is S state
    output wire S1_next,         // Assert when next-state is S1 state
    output wire Count_next,      // Assert when next-state is Count state
    output wire Wait_next,       // Assert when next-state is Wait state
    output wire done,            // Output logic
    output wire counting,        // Output logic
    output wire shift_ena        // Output logic
);

    // State Encoding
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
    assign shift_ena = (current_state == B0) || (current_state == B1) || (current_state == B2) || (current_state == B3);
    assign counting = (current_state == Count);
    assign done = (current_state == Wait);

    // Step 5: Output Assignments
    assign B3_next = (next_state == B3);
    assign S_next = (next_state == S);
    assign S1_next = (next_state == S1);
    assign Count_next = (next_state == Count);
    assign Wait_next = (next_state == Wait);

endmodule