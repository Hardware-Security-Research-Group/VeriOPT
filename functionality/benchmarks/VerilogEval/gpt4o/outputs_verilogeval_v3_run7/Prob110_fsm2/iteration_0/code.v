module TopModule (
    input clk,
    input areset,  // Asynchronous reset, active high
    input j,
    input k,
    output reg out
);

    // Step 2: State encoding using local parameters
    localparam OFF = 1'b0;
    localparam ON  = 1'b1;

    // Step 3: Declare a state register to store the current state
    reg state;

    // Step 4: State transition logic
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // Step 4a: Reset condition - set state to OFF
            state <= OFF;
        end else begin
            // Step 4b: State transitions based on current state and inputs
            case (state)
                OFF: begin
                    if (j)
                        state <= ON;  // Transition to ON if j is 1
                    else
                        state <= OFF; // Remain in OFF if j is 0
                end
                ON: begin
                    if (k)
                        state <= OFF; // Transition to OFF if k is 1
                    else
                        state <= ON;  // Remain in ON if k is 0
                end
            endcase
        end
    end

    // Step 5: Output logic
    always @(*) begin
        case (state)
            OFF: out = 1'b0; // Output 0 in OFF state
            ON:  out = 1'b1; // Output 1 in ON state
        endcase
    end

endmodule