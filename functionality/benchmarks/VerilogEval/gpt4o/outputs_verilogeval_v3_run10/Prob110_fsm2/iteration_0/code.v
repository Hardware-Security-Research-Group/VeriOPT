module TopModule (
    input clk,
    input areset,
    input j,
    input k,
    output reg out
);

// Step 2: State Encoding
parameter OFF = 1'b0, ON = 1'b1;

// Step 3: State Register Declaration
reg state;

// Step 4: Asynchronous Reset Logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Reset to OFF state
        state <= OFF;
    end else begin
        // Step 5: State Transition Logic
        case (state)
            OFF: begin
                if (j == 1) begin
                    state <= ON; // Transition from OFF to ON
                end else begin
                    state <= OFF; // Remain in OFF
                end
            end
            ON: begin
                if (k == 1) begin
                    state <= OFF; // Transition from ON to OFF
                end else begin
                    state <= ON; // Remain in ON
                end
            end
        endcase
    end
end

// Step 6: Output Logic
always @(*) begin
    case (state)
        OFF: out = 1'b0; // Output is 0 in OFF state
        ON: out = 1'b1;  // Output is 1 in ON state
    endcase
end

endmodule