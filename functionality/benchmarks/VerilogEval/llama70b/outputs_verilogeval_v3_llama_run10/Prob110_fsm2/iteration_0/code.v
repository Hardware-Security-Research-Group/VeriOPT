// Step 1: Define the Module Interface
module TopModule(
    input  clk, 
    input  areset, 
    input  j, 
    input  k, 
    output reg out
);

// Step 2: Define the States and State Machine
reg [0:0] state; // 0: OFF, 1: ON

// Step 3: Implement the State Machine Logic
always @(posedge clk or posedge areset) begin
    // Step 3a: If areset is high, reset the state to OFF
    if (areset) begin
        state <= 0; // Reset to OFF state
    end else begin
        // Step 3b: Update the state based on the current state and input signals j and k
        case (state)
            0: begin // OFF state
                if (j) begin
                    state <= 1; // Transition to ON state
                end else begin
                    state <= 0; // Stay in OFF state
                end
            end
            1: begin // ON state
                if (k) begin
                    state <= 0; // Transition to OFF state
                end else begin
                    state <= 1; // Stay in ON state
                end
            end
        endcase
    end
end

// Step 4: Assign the Output Signal
always @(*) begin
    // Step 4a: Assign the output signal out based on the current state
    case (state)
        0: out <= 0; // If in OFF state, out is 0
        1: out <= 1; // If in ON state, out is 1
    endcase
end

endmodule