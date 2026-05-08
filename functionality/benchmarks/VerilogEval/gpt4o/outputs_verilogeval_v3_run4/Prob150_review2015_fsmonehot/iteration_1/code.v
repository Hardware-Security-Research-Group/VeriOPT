module TopModule (
    input wire d,
    input wire done_counting,
    input wire ack,
    input wire [9:0] state,
    output wire B3_next,
    output wire S_next,
    output wire S1_next,
    output wire Count_next,
    output wire Wait_next,
    output wire done,
    output wire counting,
    output wire shift_ena
);

// State Declaration using one-hot encoding
parameter S = 10'b0000000001;
parameter S1 = 10'b0000000010;
parameter S11 = 10'b0000000100;
parameter S110 = 10'b0000001000;
parameter B0 = 10'b0000010000;
parameter B1 = 10'b0000100000;
parameter B2 = 10'b0001000000;
parameter B3 = 10'b0010000000;
parameter Count = 10'b0100000000;
parameter Wait = 10'b1000000000;

// Next-State Logic Implementation
// Fix: Added conditions for transitions back to S state
assign S_next = ((state == S) && (d == 0)) || // Stay in S if d=0
                ((state == S1) && (d == 0)) || // Transition to S from S1 if d=0
                ((state == S110) && (d == 0)) || // Transition to S from S110 if d=0
                ((state == Wait) && (ack == 1)); // Transition to S from Wait if ack=1

// Fix: Enhanced logic for S1_next
assign S1_next = ((state == S) && (d == 1)) || // Transition to S1 from S if d=1
                 ((state == S1) && (d == 1)); // Stay in S1 if d=1

// Fix: Ensure correct transition to B3
assign B3_next = (state == B2); // Transition to B3 from B2

// Fix: Ensure correct transition to Count
assign Count_next = (state == B3); // Transition to Count from B3

// Fix: Ensure correct transition to Wait
assign Wait_next = ((state == Count) && (done_counting == 1)); // Transition to Wait from Count if done_counting=1

// Output Logic Implementation
assign shift_ena = (state == B0) || (state == B1) || (state == B2) || (state == B3); // Assert shift_ena in B states
assign counting = (state == Count); // Assert counting in Count state
assign done = (state == Wait); // Assert done in Wait state

endmodule