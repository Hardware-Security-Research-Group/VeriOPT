module TopModule(
    input clk,
    input reset,
    input in,
    output reg out
);

// Step 1: Declare the parameters for the states (B and A)
parameter B = 1'b0, A = 1'b1;

// Step 2: Declare a register to store the current state of the state machine
reg current_state;

// Step 3: Implement the reset logic to set the state machine to the reset state (B) when the reset signal is active-high
always @(posedge clk or posedge reset) begin
    // Step 4: Reset logic
    if (reset) begin
        current_state <= B;
        out <= 1'b1;
    end else begin
        // Step 5: State transition logic
        case (current_state)
            B: begin
                if (~in) begin
                    current_state <= A;
                    out <= 1'b1;
                end else begin
                    current_state <= B;
                    out <= 1'b1;
                end
            end
            A: begin
                if (~in) begin
                    current_state <= B;
                    out <= 1'b0;
                end else begin
                    current_state <= A;
                    out <= 1'b0;
                end
            end
        endcase
    end
end

endmodule