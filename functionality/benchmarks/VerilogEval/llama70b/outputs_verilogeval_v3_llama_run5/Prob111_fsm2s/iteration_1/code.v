module TopModule(
    input clk,
    input reset,
    input j,
    input k,
    output out
);

// Step 1: Define the Module and Parameters
// Define the parameters for the two states: OFF and ON
parameter OFF = 1'b0;
parameter ON = 1'b1;

// Step 2: Declare the State Register and Output Signal
// Declare a register to store the current state
reg current_state; 
// Declare the output signal out
reg out_reg;

// Step 3: Implement the State Transition Logic
// Implement the reset logic to be synchronous with the clock signal
// Fix: Removed negedge reset from the sensitivity list to make the reset synchronous
always @(posedge clk) begin
    if (reset) begin
        // Reset the state machine to the OFF state
        current_state <= OFF; 
    end else begin
        case (current_state)
            OFF: begin
                // Implement the state transitions according to the given diagram:
                // OFF state: if j = 1, transition to ON state; otherwise, stay in OFF state
                if (j == 1'b1) begin
                    current_state <= ON; // Transition to ON state
                end else begin
                    current_state <= OFF; // Stay in OFF state
                end
            end
            ON: begin
                // Implement the state transitions according to the given diagram:
                // ON state: if k = 1, transition to OFF state; otherwise, stay in ON state
                if (k == 1'b1) begin
                    current_state <= OFF; // Transition to OFF state
                end else begin
                    current_state <= ON; // Stay in ON state
                end
            end
        endcase
    end
end

// Step 4: Implement the Output Logic
// Assign the output signal out based on the current state
always @(*) begin
    case (current_state)
        OFF: out_reg = 1'b0; // In the OFF state, out = 0
        ON: out_reg = 1'b1; // In the ON state, out = 1
    endcase
end

// Step 5: Assign the output signal
// Assign the output signal out
assign out = out_reg;

endmodule