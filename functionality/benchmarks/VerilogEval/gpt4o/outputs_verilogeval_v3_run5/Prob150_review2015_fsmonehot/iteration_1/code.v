module TopModule (
    input wire clk,         // Added clock signal for synchronous design
    input wire reset_n,     // Added reset signal, active low
    input wire d,
    input wire done_counting,
    input wire ack,
    input wire [9:0] state, // Original state input for compatibility, not used in internal logic
    output wire B3_next,
    output wire S_next,
    output wire S1_next,
    output wire Count_next,
    output wire Wait_next,
    output wire done,
    output wire counting,
    output wire shift_ena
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

    reg [9:0] next_state;     // Register for next state logic
    reg [9:0] current_state;  // Register for current state

    // Step 3: State Transition Logic
    always @(*) begin
        case (current_state) // Use current_state for internal logic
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

    // Step 4: Output Logic
    assign shift_ena = (current_state == B0) || (current_state == B1) || (current_state == B2) || (current_state == B3);
    assign counting = (current_state == Count);
    assign done = (current_state == Wait);

    // Step 5: Next-State Logic Signals
    assign B3_next = (next_state == B3);
    assign S_next = (next_state == S);
    assign S1_next = (next_state == S1);
    assign Count_next = (next_state == Count);
    assign Wait_next = (next_state == Wait);

    // Step 6: State Register Update (Sequential Logic)
    always @(posedge clk or negedge reset_n) begin
        if (!reset_n)          // Proper reset logic
            current_state <= S; // Initialize to S state
        else
            current_state <= next_state;
    end

endmodule