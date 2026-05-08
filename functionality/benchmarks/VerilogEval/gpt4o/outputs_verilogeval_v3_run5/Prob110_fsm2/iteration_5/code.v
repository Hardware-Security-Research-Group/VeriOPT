module TopModule(
    input clk,
    input areset,
    input j,
    input k,
    output reg out
);

// State Definitions
localparam OFF = 1'b0; // Define state OFF
localparam ON  = 1'b1; // Define state ON

// Register to hold the current state
reg current_state;

// Asynchronous Reset and State Transition Logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Fix: Ensure asynchronous reset sets state to OFF and output to 0
        current_state <= OFF; // Reset to OFF state
        out <= 0; // Reset output
    end else begin
        // State Transition Logic
        case (current_state)
            OFF: begin
                if (j) begin
                    current_state <= ON; // Transition to ON if j=1
                end else begin
                    current_state <= OFF; // Remain in OFF if j=0
                end
            end
            ON: begin
                if (k) begin
                    current_state <= OFF; // Transition to OFF if k=1
                end else begin
                    current_state <= ON; // Remain in ON if k=0
                end
            end
        endcase
    end
end

// Output Logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        out <= 0; // Fix: Ensure output is 0 when reset
    end else begin
        out <= (current_state == ON); // Output is 1 if state is ON, otherwise 0
    end
end

endmodule