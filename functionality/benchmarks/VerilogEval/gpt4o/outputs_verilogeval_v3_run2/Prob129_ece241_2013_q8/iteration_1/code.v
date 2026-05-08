module TopModule (
    input clk,        // Clock signal
    input aresetn,    // Asynchronous reset, active low
    input x,          // Input signal to detect sequence
    output reg z      // Output signal, asserted when "101" is detected
);

// Step 1: Define Parameters and States
parameter IDLE = 2'b00, S1 = 2'b01, S10 = 2'b10;

// Step 2: Declare Registers and Wires
reg [1:0] current_state, next_state; // State registers for FSM

// Step 3: Asynchronous Reset Logic
always @(negedge aresetn or posedge clk) begin
    if (!aresetn) begin
        current_state <= IDLE; // Reset state to IDLE
        z <= 0;                // Reset output to 0
    end else begin
        current_state <= next_state; // Update current state to next state
    end
end

// Step 4 & 5: Combinational Logic for Next State and Output
always @(*) begin
    // Default values
    next_state = current_state;
    z = 0;

    case (current_state)
        IDLE: begin
            if (x) begin
                next_state = S1; // Transition to S1 if x is 1
            end else begin
                next_state = IDLE; // Remain in IDLE if x is 0
            end
        end
        S1: begin
            if (!x) begin
                next_state = S10; // Transition to S10 if x is 0
            end else begin
                next_state = S1; // Remain in S1 if x is 1
            end
        end
        S10: begin
            if (x) begin
                next_state = S1; // Transition to S1 if x is 1
                z = 1;           // Fix: Assert z to indicate "101" detected
            end else begin
                next_state = IDLE; // Fix: Return to IDLE if x is 0
            end
        end
    endcase
end

endmodule