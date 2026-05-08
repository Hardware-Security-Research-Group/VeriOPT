// Step 1: Define the Module Interface
module TopModule(
    input  clk,
    input  areset,
    input  in,
    output reg out
);

// Step 2: Define the States and State Encoding
reg state; // 1-bit state register

// Step 3: Implement the Asynchronous Reset Logic
// Fix 1: Separate the asynchronous reset logic into a separate always block
always @(negedge areset) begin
    // Reset the state to B (1) if reset is high
    state <= 1'b1; // Fix: Asynchronous reset logic
end

// Step 4: Implement the State Transition Logic
// Fix 2: Implement the state transition logic using a separate always block
always @(posedge clk or negedge areset) begin
    // Fix 3: Check for asynchronous reset in the state transition logic
    if (!areset) begin
        state <= 1'b1; // Reset the state to B (1) if reset is high
    end else begin
        // Implement the state transition logic based on the Moore machine diagram
        case (state)
            1'b0: begin // State A
                if (in == 1'b0) begin
                    // Transition to state B if input is 0
                    state <= 1'b1;
                end else begin
                    // Stay in state A if input is 1
                    state <= 1'b0;
                end
            end
            1'b1: begin // State B
                if (in == 1'b0) begin
                    // Transition to state A if input is 0
                    state <= 1'b0;
                end else begin
                    // Stay in state B if input is 1
                    state <= 1'b1;
                end
            end
        endcase
    end
end

// Step 5: Implement the Output Logic
// Fix 4: Implement the output logic based on the current state
always @(*) begin
    // Implement the output logic based on the current state
    case (state)
        1'b0: begin // State A
            // Output 0 if the current state is A
            out <= 1'b0;
        end
        1'b1: begin // State B
            // Output 1 if the current state is B
            out <= 1'b1;
        end
    endcase
end

endmodule