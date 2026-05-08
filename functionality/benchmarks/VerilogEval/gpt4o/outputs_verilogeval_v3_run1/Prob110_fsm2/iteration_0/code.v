module TopModule (
    input clk,        // Clock input
    input areset,     // Asynchronous reset input (active high)
    input j,          // Input j
    input k,          // Input k
    output reg out    // Output out
);

    // Parameters for state encoding
    parameter OFF = 1'b0; // State OFF
    parameter ON = 1'b1;  // State ON

    // State register to hold the current state
    reg state;

    // Asynchronous reset and state transition logic
    always @(posedge clk or posedge areset) begin
        // Step 3: Asynchronous Reset Logic
        if (areset) begin
            state <= OFF; // Reset to state OFF
        end else begin
            // Step 4: State Transition Logic
            case (state)
                OFF: begin
                    if (j) begin
                        state <= ON; // Transition from OFF to ON on j=1
                    end else begin
                        state <= OFF; // Remain in OFF on j=0
                    end
                end
                ON: begin
                    if (k) begin
                        state <= OFF; // Transition from ON to OFF on k=1
                    end else begin
                        state <= ON; // Remain in ON on k=0
                    end
                end
            endcase
        end
    end

    // Step 5: Output Logic
    // Assign output based on current state
    always @(*) begin
        case (state)
            OFF: out = 1'b0; // Output 0 in state OFF
            ON:  out = 1'b1; // Output 1 in state ON
        endcase
    end

endmodule