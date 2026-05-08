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
                end
                // Remain in OFF if j=0
                out <= 0; // Output is 0 in OFF state
            end
            ON: begin
                if (k) begin
                    current_state <= OFF; // Transition to OFF if k=1
                end
                // Remain in ON if k=0
                out <= 1; // Output is 1 in ON state
            end
        endcase
    end
end

endmodule