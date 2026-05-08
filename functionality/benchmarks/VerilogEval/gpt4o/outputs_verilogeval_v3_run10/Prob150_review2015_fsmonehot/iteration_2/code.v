module TopModule (
    input wire clk,        // Added clock input
    input wire reset,      // Added reset input
    input wire d,
    input wire done_counting,
    input wire ack,
    input wire [9:0] state,
    output wire B3_next,
    output wire S_next,
    output wire S1_next,
    output wire Count_next,
    output wire Wait_next,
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

    // State Transition Logic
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

    // Output Logic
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

    // Next State Output Logic
    assign B3_next = (next_state == B3);
    assign S_next = (next_state == S);
    assign S1_next = (next_state == S1);
    assign Count_next = (next_state == Count);
    assign Wait_next = (next_state == Wait);

    // State Register Update
    always @(posedge clk or negedge reset) begin
        if (!reset)
            current_state <= S; // Properly reset to initial state
        else
            current_state <= next_state;
    end

endmodule