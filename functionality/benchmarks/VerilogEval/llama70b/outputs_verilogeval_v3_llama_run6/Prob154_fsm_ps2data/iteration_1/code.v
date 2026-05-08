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

// Step 14: Add a new register to hold the value of out_bytes
reg [23:0] out_bytes_reg;

// Step 15: Update the out_bytes_reg only when the state is BYTE3
always @(posedge clk or negedge reset) begin
    if (~reset) begin
        out_bytes_reg <= 24'd0;
    end else if (state == BYTE3) begin
        // Step 16: Update out_bytes_reg with the current byte values
        out_bytes_reg <= {byte1, byte2, byte3};
    end
end

// Step 17: Assign the out_bytes signal only when the done signal is asserted
assign out_bytes = (done) ? out_bytes_reg : 24'd0;

// Step 18: Assign the done signal based on the current state
assign done = (state == BYTE3);

// Step 19: Add checks to handle invalid input bytes
// This step is not explicitly implemented in the code, but it is assumed that the input bytes are valid

endmodule