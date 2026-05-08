module TopModule(
    input clk,
    input reset,
    input [7:0] in,
    output [23:0] out_bytes,
    output done
);

// Step 1: Define the module interface
// The module interface has been defined above as per the problem statement

// Step 2: Determine the finite state machine (FSM) states
// Define the states as:
// IDLE: initial state, waiting for a byte with in[3]=1
// BYTE1: first byte of the message
// BYTE2: second byte of the message
// BYTE3: third byte of the message
parameter IDLE = 2'd0;
parameter BYTE1 = 2'd1;
parameter BYTE2 = 2'd2;
parameter BYTE3 = 2'd3;

reg [1:0] state;
reg [1:0] next_state;

// Step 3: Implement the state transition logic
// Use a case statement to handle different states
always @(posedge clk or negedge reset) begin
    if (~reset) begin
        // Step 4: Initialize the state to IDLE on reset
        state <= IDLE;
    end else begin
        // Step 5: Transition to the next state based on the current state and input
        case (state)
            IDLE: begin
                if (in[3] == 1'b1) begin
                    // Step 6: Transition to BYTE1 if in[3] is 1
                    state <= BYTE1;
                end else begin
                    state <= IDLE;
                end
            end
            BYTE1: begin
                // Step 7: Transition to BYTE2
                state <= BYTE2;
            end
            BYTE2: begin
                // Step 8: Transition to BYTE3
                state <= BYTE3;
            end
            BYTE3: begin
                // Step 9: Transition back to IDLE
                state <= IDLE;
            end
        endcase
    end
end

reg [7:0] byte1;
reg [7:0] byte2;
reg [7:0] byte3;

// Step 10: Update the output bytes based on the current state and input
always @(posedge clk or negedge reset) begin
    if (~reset) begin
        byte1 <= 8'd0;
        byte2 <= 8'd0;
        byte3 <= 8'd0;
    end else begin
        case (state)
            IDLE: begin
                // Do nothing
            end
            BYTE1: begin
                // Step 11: Store the input byte in byte1
                byte1 <= in;
            end
            BYTE2: begin
                // Step 12: Store the input byte in byte2
                byte2 <= in;
            end
            BYTE3: begin
                // Step 13: Store the input byte in byte3
                byte3 <= in;
            end
        endcase
    end
end

// Step 14: Assign the out_bytes signal
// Fix: Update the out_bytes signal to be assigned a value of {byte1, byte2, byte3} when the done signal is asserted,
// and assign a value of 24'd0 otherwise
assign out_bytes = (done) ? {byte1, byte2, byte3} : (state == BYTE3) ? {byte1, byte2, byte3} : 24'd0;

// Step 15: Assign the done signal
// Fix: Assert the done signal only when the state is BYTE3 and the out_bytes signal has a valid value
assign done = (state == BYTE3) && (out_bytes == {byte1, byte2, byte3});

endmodule