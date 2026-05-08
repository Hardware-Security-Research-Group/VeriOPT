module TopModule (
    input clk,
    input areset,
    input j,
    input k,
    output reg out
);

// Step 2: State Register Declaration
// Declare the state register to keep track of the current state
reg state;

// Step 1: Define Parameters for States
parameter OFF = 1'b0;
parameter ON = 1'b1;

// Step 3: Asynchronous Reset Logic
// Always block sensitive to the positive edge of clk and areset
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Reset state to OFF when areset is high
        state <= OFF;
    end else begin
        // Step 4: State Transition Logic
        case (state)
            OFF: begin
                // Transition from OFF to ON if j is 1
                if (j) begin
                    state <= ON;
                end
                // Remain in OFF if j is 0
                else begin
                    state <= OFF;
                end
            end

            ON: begin
                // Transition from ON to OFF if k is 1
                if (k) begin
                    state <= OFF;
                end
                // Remain in ON if k is 0
                else begin
                    state <= ON;
                end
            end
        endcase
    end
end

// Step 5: Output Logic
// Assign the output based on the current state
always @(state) begin
    case (state)
        OFF: out = 1'b0;
        ON:  out = 1'b1;
    endcase
end

endmodule