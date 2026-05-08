// Step 1: Define the Module Interface
module TopModule(
    input clk,
    input reset,
    input [7:0] in,
    output reg done
);

// Step 2: Determine the Finite State Machine (FSM) States
reg [1:0] state; // 2-bit register to store the current state
parameter IDLE = 2'd0; // Initial state
parameter BYTE1 = 2'd1; // First byte of a message received
parameter BYTE2 = 2'd2; // Second byte of a message received
parameter BYTE3 = 2'd3; // Third byte of a message received

// Step 3: Define the State Transitions
reg [1:0] next_state; // 2-bit register to store the next state

// Step 4: Implement the FSM Logic
always @(posedge clk or posedge reset) begin
    // Step 5: Handle Reset and Clock Edge
    if (reset) begin
        // Reset the FSM to the IDLE state
        state <= IDLE;
        done <= 0;
    end else begin
        // Step 3: Define the State Transitions
        case (state)
            IDLE: begin
                // Transition to BYTE1 when a byte with in[3]=1 is received
                if (in[3] == 1) begin
                    state <= BYTE1;
                end else begin
                    state <= IDLE;
                end
            end
            BYTE1: begin
                // Transition to BYTE2 when a byte is received
                state <= BYTE2;
            end
            BYTE2: begin
                // Transition to BYTE3 when a byte is received
                state <= BYTE3;
            end
            BYTE3: begin
                // Transition to IDLE and set done to 1
                state <= IDLE;
                // Fix: Set done to 1 only when transitioning from BYTE3 to IDLE
                done <= 1;
            end
        endcase
    end
end

// Step 6: Implement the Output Logic
// Fix: Reset done to 0 when not in BYTE3 state
always @(posedge clk) begin
    if (state != BYTE3) begin
        // Fix: Set done to 0 when not in BYTE3 state
        done <= 0;
    end
end

endmodule