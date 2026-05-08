// Step 1: Define the module interface
module TopModule(
    input clk, 
    input reset, 
    input j, 
    input k, 
    output reg out
);

// Step 2: Define the state machine states and transitions
reg [1:0] state; // 2 states: OFF (0) and ON (1)

// Step 3: Define the output signal
// out is 0 in OFF state and 1 in ON state

// Step 4: Implement the state machine using a finite state machine (FSM)
always @(posedge clk) begin
    // Step 4a: Implement the state transitions
    case (state)
        0: begin // OFF state
            if (j) begin // If j is 1, transition to ON state
                state <= 1;
            end else begin // If j is 0, stay in OFF state
                state <= 0;
            end
        end
        1: begin // ON state
            if (k) begin // If k is 1, transition to OFF state
                state <= 0;
            end else begin // If k is 0, stay in ON state
                state <= 1;
            end
        end
    endcase
    
    // Step 5: Implement the reset logic
    if (reset) begin // If reset signal is high, reset the state machine to OFF state
        state <= 0;
    end
end

// Step 3: Implement the output signal
always @(*) begin
    case (state)
        0: out <= 0; // out is 0 in OFF state
        1: out <= 1; // out is 1 in ON state
    endcase
end

endmodule