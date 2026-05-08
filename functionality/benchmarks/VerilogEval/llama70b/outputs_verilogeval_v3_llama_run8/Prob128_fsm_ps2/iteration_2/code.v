module TopModule(
    input clk,
    input reset,
    input [7:0] in,
    output reg done
);

// Step 1: Define the Module Interface
// The module name is 'TopModule' with the specified input and output ports

// Step 2: Determine the Finite State Machine (FSM) States
// Define the possible states of the FSM
reg [1:0] state; // 2-bit register to hold the current state
parameter IDLE = 2'b00; // initial state, waiting for a byte with in[3]=1
parameter BYTE1 = 2'b01; // first byte of a message received, waiting for the next two bytes
parameter BYTE2 = 2'b10; // second byte of a message received, waiting for the third byte
parameter BYTE3 = 2'b11; // third byte of a message received
parameter DONE = 2'b11; // done state, hold done signal high for at least one clock cycle

// Step 3: Implement the FSM Logic
// Use a case statement to implement the state transitions and logic
always @(posedge clk or posedge reset) begin
    if (reset) begin // Step 4: Implement the Reset Logic
        // When reset is high, reset the FSM to the IDLE state
        state <= IDLE;
        done <= 0;
    end else begin
        case (state)
            IDLE: begin
                // Reset done to 0 in IDLE state // Fix: Reset done to 0 in IDLE state
                done <= 0;
                // Check if in[3] is 1, if so, transition to BYTE1
                if (in[3] == 1'b1) begin
                    state <= BYTE1;
                end else begin
                    state <= IDLE;
                end
            end
            BYTE1: begin
                // Reset done to 0 in BYTE1 state // Additional Fix: Reset done to 0 in BYTE1 state
                done <= 0;
                state <= BYTE2;
            end
            BYTE2: begin
                // Reset done to 0 in BYTE2 state // Additional Fix: Reset done to 0 in BYTE2 state
                done <= 0;
                state <= BYTE3;
            end
            BYTE3: begin
                // Check if current byte is the last byte of the message
                // Transition to DONE state if it is the last byte // Fix: Transition to DONE state if it is the last byte
                if (in[3] == 1'b0) begin
                    state <= DONE;
                end else begin
                    // If not the last byte, transition back to IDLE // Fix: Transition back to IDLE if not the last byte
                    state <= IDLE;
                end
            end
            DONE: begin
                // Set done to 1 in DONE state // Fix: Set done to 1 in DONE state
                done <= 1;
                // Transition back to IDLE after setting done to 1 // Fix: Transition back to IDLE after setting done to 1
                state <= IDLE;
            end
        endcase
    end
end

// Step 5: Implement the Counter Logic is not needed in this design
// Instead, we use the state machine to keep track of the number of bytes received

// Step 6: Combine the Logic
// The logic is combined in the above always block

endmodule