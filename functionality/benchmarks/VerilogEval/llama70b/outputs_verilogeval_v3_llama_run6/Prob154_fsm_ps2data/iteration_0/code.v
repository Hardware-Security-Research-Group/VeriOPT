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
always @(posedge clk or posedge reset) begin
    if (reset) begin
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

// Step 10: Define the output logic
// Use a case statement to handle different states
reg [23:0] byte1;
reg [23:0] byte2;
reg [23:0] byte3;
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Step 11: Initialize the output bytes to 0 on reset
        byte1 <= 24'd0;
        byte2 <= 24'd0;
        byte3 <= 24'd0;
    end else begin
        // Step 12: Update the output bytes based on the current state and input
        case (state)
            IDLE: begin
                // Step 13: Do nothing in IDLE state
            end
            BYTE1: begin
                // Step 14: Store the input byte in byte1
                byte1 <= {in, 16'd0};
            end
            BYTE2: begin
                // Step 15: Store the input byte in byte2
                byte2 <= {in, 8'd0};
            end
            BYTE3: begin
                // Step 16: Store the input byte in byte3
                byte3 <= in;
            end
        endcase
    end
end

// Step 17: Assign the output bytes to out_bytes
assign out_bytes = {byte1[7:0], byte2[7:0], byte3[7:0]};

// Step 18: Assign the done signal
assign done = (state == BYTE3);

endmodule