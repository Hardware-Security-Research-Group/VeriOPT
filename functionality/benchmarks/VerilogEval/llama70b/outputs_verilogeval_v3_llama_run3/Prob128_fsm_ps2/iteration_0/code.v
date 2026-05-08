module TopModule(
    input clk,
    input reset,
    input [7:0] in,
    output reg done
);

// Step 2.1: Define an enumeration of states for the FSM
parameter SEARCH = 2'b00, BYTE1 = 2'b01, BYTE2 = 2'b10, BYTE3 = 2'b11;

// Step 5.1: Use a register to keep track of the current state
reg [1:0] state;

// Step 5.2: Use a register to keep track of the number of bytes received in the current message (0, 1, or 2)
reg [1:0] byte_count;

// Step 1.1: Define the module interface
// (Implicitly defined by the module declaration above)

// Step 1.2: Declare the input and output ports
// (Implicitly defined by the module declaration above)

// Step 3: Implement the state transition logic
always @(posedge clk) begin
    // Step 3.1: In the "SEARCH" state, check if the current input byte has in[3]=1. If so, transition to the "BYTE1" state.
    if (state == SEARCH) begin
        if (in[3] == 1'b1) begin
            state <= BYTE1;
            byte_count <= 1'b01;
        end else begin
            state <= SEARCH;
        end
    // Step 3.2: In the "BYTE1" state, transition to the "BYTE2" state after receiving the first byte.
    end else if (state == BYTE1) begin
        state <= BYTE2;
        byte_count <= 1'b10;
    // Step 3.3: In the "BYTE2" state, transition to the "BYTE3" state after receiving the second byte.
    end else if (state == BYTE2) begin
        state <= BYTE3;
        byte_count <= 1'b11;
    // Step 3.4: In the "BYTE3" state, signal done in the next cycle and transition back to the "SEARCH" state.
    end else if (state == BYTE3) begin
        state <= SEARCH;
        byte_count <= 1'b00;
    end
    // Step 4: Implement the reset logic
    if (reset == 1'b1) begin
        state <= SEARCH;
        byte_count <= 1'b00;
    end
end

// Step 6: Output the done signal
always @(posedge clk) begin
    // Step 6.1: Set the done signal to 1 in the cycle immediately after the third byte of each message was successfully received.
    if (state == BYTE3) begin
        done <= 1'b1;
    // Step 6.2: Set the done signal to 0 in all other cycles.
    end else begin
        done <= 1'b0;
    end
    // Step 4: Implement the reset logic
    if (reset == 1'b1) begin
        done <= 1'b0;
    end
end

endmodule