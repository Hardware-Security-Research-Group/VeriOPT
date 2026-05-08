module TopModule (
    input  clk,      // Clock input
    input  reset,    // Synchronous reset, active high
    input  j,        // Input j for state transition
    input  k,        // Input k for state transition
    output reg out   // Output indicating the current state
);

    // Step 1: Define Parameters for States
    parameter OFF = 1'b0; // Define OFF state
    parameter ON  = 1'b1; // Define ON state

    // Declare Register for Current State
    reg current_state;    // Register to hold the current state

    // Step 2: Synchronous State Transition Logic
    always @(posedge clk) begin
        if (reset) begin
            // If reset is active, go to OFF state
            current_state <= OFF;
        end else begin
            case (current_state)
                OFF: begin
                    // Transition logic for OFF state
                    if (j == 1) begin
                        current_state <= ON; // Transition to ON state if j=1
                    end else begin
                        current_state <= OFF; // Remain in OFF state if j=0
                    end
                end
                ON: begin
                    // Transition logic for ON state
                    if (k == 1) begin
                        current_state <= OFF; // Transition to OFF state if k=1
                    end else begin
                        current_state <= ON; // Remain in ON state if k=0
                    end
                end
            endcase
        end
    end

    // Step 3: Output Logic
    always @(*) begin
        case (current_state)
            OFF: out = 1'b0; // Output is 0 in OFF state
            ON:  out = 1'b1; // Output is 1 in ON state
        endcase
    end

endmodule