// Step 1: Define the module and its ports
module TopModule(
    input  clk,
    input  areset,
    input  j,
    input  k,
    output reg out
);

// Step 2: Define the states and their corresponding outputs
reg [0:0] state; // 0: OFF, 1: ON

// Step 3: Define the state transition logic
always @(posedge clk or posedge areset) begin
    // Step 4: Implement the asynchronous reset
    if (areset) begin
        state <= 0; // Reset to OFF state
    end else begin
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

// Step 5: Implement the Moore state machine
// The state is already updated in the always block above

// Step 6: Assign the output
always @(*) begin
    case (state)
        0: out <= 0; // Output 0 for OFF state
        1: out <= 1; // Output 1 for ON state
    endcase
end

endmodule