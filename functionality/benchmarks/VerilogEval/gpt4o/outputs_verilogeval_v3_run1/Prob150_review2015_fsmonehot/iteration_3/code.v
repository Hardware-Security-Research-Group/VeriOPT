module TopModule (
    input d,
    input done_counting,
    input ack,
    input [9:0] state,
    output B3_next,
    output S_next,
    output S1_next,
    output Count_next,
    output Wait_next,
    output done,
    output counting,
    output shift_ena
);

    // State encoding using one-hot representation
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

    // State Transition Logic
    // Step 1: Determine next state based on current state and inputs
    assign S_next     = (state == S     && d == 0) || (state == S1    && d == 0) || (state == S110  && d == 0) || (state == Wait && ack == 1);
    assign S1_next    = (state == S     && d == 1);
    assign S11_next   = (state == S1    && d == 1) || (state == S11   && d == 1);
    assign S110_next  = (state == S11   && d == 0);
    assign B0_next    = (state == S110  && d == 1);
    assign B1_next    = (state == B0);
    assign B2_next    = (state == B1);
    assign B3_next    = (state == B2);
    // Fix: Ensure Count_next is correctly asserted when transitioning from B3 or remaining in Count if done_counting is 0
    assign Count_next = (state == B3) || (state == Count && done_counting == 0);
    // Fix: Ensure Wait_next is accurately asserted based on done_counting being 1
    // Additional check to ensure precise transition handling
    assign Wait_next  = (state == Count && done_counting == 1);

    // Output Logic
    // Step 2: Define output signals based on current state
    assign shift_ena  = (state == B0) || (state == B1) || (state == B2) || (state == B3);
    assign counting   = (state == Count);
    assign done       = (state == Wait);

endmodule