module TopModule(
    input clk,
    input reset,
    input data,
    output reg start_shifting
);

// Step 1: Define the Module Interface
// Module name: TopModule
// Input ports: clk, reset, data
// Output port: start_shifting

// Step 2: Determine the Finite-State Machine (FSM) States
// Define the states:
// S0: Initial state, waiting for the first '1'
// S1: Received the first '1', waiting for the second '1'
// S2: Received the sequence '11', waiting for the '0'
// S3: Received the sequence '110', waiting for the final '1'
// S4: Received the sequence '1101', set start_shifting to 1
reg [1:0] state;
parameter S0 = 2'b00;
parameter S1 = 2'b01;
parameter S2 = 2'b10;
parameter S3 = 2'b11;

// Step 3: Implement the State Transitions
// Define the state transitions based on the input data and current state
// Use a case statement to handle each state and input combination
always @(posedge clk) begin
    // Step 4: Implement the Reset Logic
    // Reset the FSM to the initial state (S0) when the reset signal is active high
    if (reset) begin
        // Fix: Reset the state machine to the initial state (S0) and reset the output signal start_shifting to 0
        state <= S0;
        start_shifting <= 0;
    end else begin
        case (state)
            S0: begin
                // Waiting for the first '1'
                if (data) begin
                    state <= S1;
                end else begin
                    state <= S0;
                end
            end
            S1: begin
                // Received the first '1', waiting for the second '1'
                if (data) begin
                    state <= S2;
                end else begin
                    // Fix: If the input data is not '1', reset the state machine to the initial state (S0)
                    state <= S0;
                end
            end
            S2: begin
                // Received the sequence '11', waiting for the '0'
                if (!data) begin
                    state <= S3;
                end else begin
                    // Fix: If the input data is not '0', reset the state machine to the initial state (S0)
                    state <= S1;
                end
            end
            S3: begin
                // Received the sequence '110', waiting for the final '1'
                if (data) begin
                    // Step 5: Implement the Output Logic
                    // Set start_shifting to 1 when the sequence 1101 is found
                    // Fix: Keep start_shifting at 1 until the reset signal is active high
                    start_shifting <= 1;
                    // Fix: Reset the state machine to the initial state (S0) after setting start_shifting to 1
                    state <= S0;
                end else begin
                    // Fix: If the input data is not '1', reset the state machine to the initial state (S0)
                    state <= S0;
                end
            end
            default: state <= S0;
        endcase
    end
end

// Step 6: Implement the Sequential Logic
// Use a reg to store the current state
// Use a always block to implement the state transitions and output logic
// Use a positive edge trigger to update the state and output on each clock cycle

endmodule