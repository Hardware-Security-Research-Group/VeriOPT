module TopModule (
    input wire clk,             // Clock signal needed for state update
    input wire resetn,          // Active low reset signal
    input wire d,
    input wire done_counting,
    input wire ack,
    input wire [9:0] state,     // State input as expected by the testbench
    output wire B3_next,
    output wire S_next,
    output wire S1_next,
    output wire Count_next,
    output wire Wait_next,
    output wire done,
    output wire counting,
    output wire shift_ena
);

    // Step 2: Define State Encoding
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

    // Step 3: State Transition Logic
    reg [9:0] current_state, next_state;
    always @(*) begin
        case(state)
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
            default: next_state = S; // Default state
        endcase
    end

    // Step 4: Output Logic
    assign shift_ena = (state == B0) | (state == B1) | (state == B2) | (state == B3);
    assign counting = (state == Count);
    assign done = (state == Wait);

    // Step 5: Next-State Logic Outputs
    assign B3_next = (next_state == B3);
    assign S_next = (next_state == S);
    assign S1_next = (next_state == S1);
    assign Count_next = (next_state == Count);
    assign Wait_next = (next_state == Wait);

    // Step 6: State Register Update
    // Update current state on clock edge; asynchronous reset
    always @(posedge clk or negedge resetn) begin
        if (!resetn)
            current_state <= S; // Reset to initial state S
        else
            current_state <= next_state; // Update state
    end

    // Debugging: Print state transitions
    always @(posedge clk) begin
        // Print the current state and next state for debugging purposes
        $display("Time: %0t | Current State: %b | Next State: %b | Inputs: d=%b, done_counting=%b, ack=%b", 
                 $time, state, next_state, d, done_counting, ack);
    end

endmodule