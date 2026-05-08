module TopModule(
    input wire clk,            // Clock input for sequential logic
    input wire rst_n,          // Active-low reset input
    input wire d,
    input wire done_counting,
    input wire ack,
    input wire [9:0] state,    // State input to synchronize with internal state machine
    output wire B3_next,
    output wire S_next,
    output wire S1_next,
    output wire Count_next,
    output wire Wait_next,
    output wire done,
    output wire counting,
    output wire shift_ena
);

// Define states using one-hot encoding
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

// Registers to hold the current and next state
reg [9:0] next_state;
reg [9:0] current_state;

// State transition logic
always @(*) begin
    case (current_state)
        // S state transitions
        S:    next_state = (d == 1) ? S1 : S;
        
        // S1 state transitions
        S1:   next_state = (d == 1) ? S11 : S;
        
        // S11 state transitions
        S11:  next_state = (d == 1) ? S11 : S110;
        
        // S110 state transitions
        S110: next_state = (d == 1) ? B0 : S;
        
        // B0 to B3 state transitions
        B0:   next_state = B1;
        B1:   next_state = B2;
        B2:   next_state = B3;
        B3:   next_state = Count;
        
        // Count state transitions
        Count: next_state = (done_counting == 1) ? Wait : Count;
        
        // Wait state transitions
        Wait: next_state = (ack == 1) ? S : Wait;
        
        // Default to S state for safety
        default: next_state = S;
    endcase
end

// Output logic
assign shift_ena = (current_state == B0) || (current_state == B1) || (current_state == B2) || (current_state == B3); // Ensure shift_ena is correctly asserted
assign counting = (current_state == Count); // Ensure counting is correctly asserted
assign done = (current_state == Wait); // Ensure done is correctly asserted

// Next-state signals
assign B3_next = (next_state == B3);
assign S_next = (next_state == S);
assign S1_next = (next_state == S1);
assign Count_next = (next_state == Count);
assign Wait_next = (next_state == Wait);

// Sequential logic to update current state
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset logic to initialize current_state to S
        current_state <= S;
    end else begin
        // Synchronize current_state with external state input if needed
        current_state <= state; // Corrected: Synchronize with the state input
    end
end

endmodule