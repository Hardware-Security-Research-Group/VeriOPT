module TopModule (
    input clk,
    input reset,
    input in,
    output reg out
);

    // Step 2: State and Output Declaration
    // Define state parameters using localparam for better readability and maintenance
    localparam STATE_A = 2'b00;
    localparam STATE_B = 2'b01;
    localparam STATE_C = 2'b10;
    localparam STATE_D = 2'b11;

    // Declare registers for current_state, next_state, and output
    reg [1:0] current_state, next_state;

    // Step 3: State Transition Logic
    // Use an always block triggered by the positive edge of the clock to handle state transitions
    always @(posedge clk) begin
        if (reset) begin
            // Synchronous active high reset to set current_state to STATE_A
            current_state <= STATE_A;
        end else begin
            // Update current_state with next_state at every positive edge of the clock
            current_state <= next_state;
        end
    end

    // Step 4: Next State Logic
    // Use a combinational always block to determine the next_state based on current_state and input
    always @(*) begin
        case (current_state)
            STATE_A: begin
                if (in == 0)
                    next_state = STATE_A; // Remain in STATE_A
                else
                    next_state = STATE_B; // Transition to STATE_B
            end
            STATE_B: begin
                if (in == 0)
                    next_state = STATE_C; // Transition to STATE_C
                else
                    next_state = STATE_B; // Remain in STATE_B
            end
            STATE_C: begin
                if (in == 0)
                    next_state = STATE_A; // Transition to STATE_A
                else
                    next_state = STATE_D; // Transition to STATE_D
            end
            STATE_D: begin
                if (in == 0)
                    next_state = STATE_C; // Transition to STATE_C
                else
                    next_state = STATE_B; // Transition to STATE_B
            end
            default: next_state = STATE_A; // Default case to STATE_A
        endcase
    end

    // Step 5: Output Logic
    // Use another always block to set the output based on current_state
    always @(*) begin
        case (current_state)
            STATE_D: out = 1; // For STATE_D, set out = 1
            default: out = 0; // For all other states, set out = 0
        endcase
    end

endmodule