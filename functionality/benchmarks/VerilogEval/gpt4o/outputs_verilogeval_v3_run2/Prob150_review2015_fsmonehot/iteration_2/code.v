module TopModule (
    input wire clk,
    input wire reset_n,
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

    // State Encoding using One-Hot Encoding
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

    // Fix: Add register for current state
    reg [9:0] current_state;

    // State Transition Logic
    reg [9:0] next_state;

    // Sequential Logic to update current_state
    // Fix: Ensure state updates on clock edge and reset initializes to S
    always @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            current_state <= S; // Initialize to S on reset
        else
            current_state <= next_state;
    end

    // Combinational logic for state transitions
    always @(*) begin
        case (current_state)
            S: begin
                if (d == 1)
                    next_state = S1;
                else
                    next_state = S;
            end
            S1: begin
                if (d == 1)
                    next_state = S11;
                else
                    next_state = S;
            end
            S11: begin
                if (d == 1)
                    next_state = S11;
                else
                    next_state = S110;
            end
            S110: begin
                if (d == 1)
                    next_state = B0;
                else
                    next_state = S;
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
                if (done_counting == 1)
                    next_state = Wait;
                else
                    next_state = Count;
            end
            Wait: begin
                if (ack == 1)
                    next_state = S;  // Ensure transition to S from Wait is correctly captured
                else
                    next_state = Wait;
            end
            default: next_state = S;
        endcase
    end

    // Output Logic
    assign shift_ena = (current_state == B0) || (current_state == B1) || (current_state == B2) || (current_state == B3);
    assign counting  = (current_state == Count);
    assign done      = (current_state == Wait);

    // Implement Next-State Logic Outputs
    // Fix: Ensure S_next is asserted correctly for transitions back to S
    assign B3_next    = (next_state == B3);
    assign S_next     = (next_state == S);
    assign S1_next    = (next_state == S1);
    assign Count_next = (next_state == Count);
    assign Wait_next  = (next_state == Wait);

endmodule