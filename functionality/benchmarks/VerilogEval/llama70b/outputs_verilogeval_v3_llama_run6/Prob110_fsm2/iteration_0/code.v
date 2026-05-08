// Define the TopModule
module TopModule(
    input  clk,
    input  areset,
    input  j,
    input  k,
    output reg out
);

// Step 1: Define the parameters and registers
// Define an enumeration for the states (OFF and ON)
parameter OFF = 1'b0;
parameter ON = 1'b1;

// Declare a register to hold the current state
reg state;

// Step 2: State Machine Logic
// Implement the state machine logic using a case statement
// to handle the different states and inputs
always @(posedge clk or posedge areset) begin
    // Step 3: Asynchronous Reset
    // If the reset is active-high, reset the current state to OFF
    if (areset) begin
        state <= OFF;
    end else begin
        // Implement the state transition logic
        case (state)
            OFF: begin
                // Check the input values (j and k) and assign the next state
                if (j) begin
                    state <= ON;
                end else begin
                    state <= OFF;
                end
            end
            ON: begin
                // Check the input values (j and k) and assign the next state
                if (k) begin
                    state <= OFF;
                end else begin
                    state <= ON;
                end
            end
            default: begin
                state <= OFF;
            end
        endcase
    end
end

// Step 4: Output Logic
// Implement the output logic using a case statement
// to assign the output (out) based on the current state
always @(*) begin
    case (state)
        OFF: begin
            // Assign the output (out) to 0 when the state is OFF
            out <= 1'b0;
        end
        ON: begin
            // Assign the output (out) to 1 when the state is ON
            out <= 1'b1;
        end
        default: begin
            out <= 1'b0;
        end
    endcase
end

endmodule