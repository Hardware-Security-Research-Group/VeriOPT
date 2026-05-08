module TopModule(
    input clk,
    input areset,
    input j,
    input k,
    output reg out
);

// State Definitions
localparam OFF = 1'b0; // Step 2: Define state OFF
localparam ON  = 1'b1; // Step 2: Define state ON

// Register to hold the current state
reg current_state; // Step 3: Declare register for current state

// Asynchronous Reset and State Transition Logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Fix: Ensure asynchronous reset sets state to OFF
        current_state <= OFF; // Step 4: Reset to OFF state
    end else begin
        // Step 5: State Transition Logic
        case (current_state)
            OFF: begin
                if (j) begin
                    // Fix: Transition to ON if j=1
                    current_state <= ON; // Transition to ON state
                end
                // Remain in OFF if j=0 (implicitly handled)
            end
            ON: begin
                if (k) begin
                    // Fix: Transition to OFF if k=1
                    current_state <= OFF; // Transition to OFF state
                end
                // Remain in ON if k=0 (implicitly handled)
            end
        endcase
    end
end

// Output Logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        out <= 0; // Fix: Ensure output is 0 when reset
    end else begin
        case (current_state)
            OFF: out <= 0; // Step 6: Set output to 0 in OFF state
            ON:  out <= 1; // Step 6: Set output to 1 in ON state
        endcase
    end
end

endmodule