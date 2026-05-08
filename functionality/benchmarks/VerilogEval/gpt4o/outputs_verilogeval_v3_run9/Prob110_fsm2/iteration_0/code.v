module TopModule (
    input  wire clk,         // Clock input
    input  wire areset,      // Asynchronous reset input
    input  wire j,           // Input j
    input  wire k,           // Input k
    output reg out           // Output
);

    // Step 1: Define State Parameters
    localparam OFF = 1'b0;
    localparam ON  = 1'b1;

    // Step 2: Declare State Register
    reg state, next_state;

    // Step 3: State Register (Sequential Logic)
    always @(posedge clk or posedge areset) begin
        // Reset Logic: If areset is active, set state to OFF
        if (areset) begin
            state <= OFF;
        end else begin
            // State Transition: Update current state to next state
            state <= next_state;
        end
    end

    // Step 4: Next State Logic (Combinational Logic)
    always @(*) begin
        case (state)
            OFF: begin
                // If in OFF state
                if (j) begin
                    next_state = ON; // j=1 -> Transition to ON
                end else begin
                    next_state = OFF; // j=0 -> Remain in OFF
                end
            end
            ON: begin
                // If in ON state
                if (k) begin
                    next_state = OFF; // k=1 -> Transition to OFF
                end else begin
                    next_state = ON; // k=0 -> Remain in ON
                end
            end
            default: begin
                next_state = OFF; // Default case, should not occur
            end
        endcase
    end

    // Step 5: Output Logic
    always @(*) begin
        case (state)
            OFF: out = 1'b0; // OFF state, output is 0
            ON:  out = 1'b1; // ON state, output is 1
            default: out = 1'b0; // Default case, should not occur
        endcase
    end

endmodule