module TopModule(
    input clk,
    input areset,
    input j,
    input k,
    output reg out
);

// Step 2: State Definitions
// Define states OFF and ON using local parameters
localparam OFF = 1'b0;
localparam ON  = 1'b1;

// Step 3: Register Declarations
// Register to hold the current state
reg current_state;

// Step 4: Asynchronous Reset Logic
// Always block sensitive to clk and areset
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // If areset is high, reset to OFF state
        current_state <= OFF;
    end else begin
        // Step 5: State Transition Logic
        case (current_state)
            OFF: begin
                // Transition from OFF
                if (j) begin
                    current_state <= ON; // Transition to ON if j=1
                end else begin
                    current_state <= OFF; // Remain in OFF if j=0
                end
            end
            ON: begin
                // Transition from ON
                if (k) begin
                    current_state <= OFF; // Transition to OFF if k=1
                end else begin
                    current_state <= ON; // Remain in ON if k=0
                end
            end
        endcase
    end
end

// Step 6: Output Logic
// Assign output based on the current state
always @(posedge clk or posedge areset) begin
    if (areset) begin
        out <= 0; // Ensure output is 0 when reset
    end else begin
        case (current_state)
            OFF: out <= 0;
            ON:  out <= 1;
        endcase
    end
end

endmodule