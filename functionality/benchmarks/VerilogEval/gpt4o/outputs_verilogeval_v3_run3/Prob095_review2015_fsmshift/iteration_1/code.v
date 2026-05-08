module TopModule (
    input clk,
    input reset,
    output reg shift_ena
);

    // Parameters to define states
    parameter IDLE = 1'b0;
    parameter SHIFT = 1'b1;

    // Registers to hold the current state and the next state
    reg state, next_state;
    
    // Register to count the number of cycles in SHIFT state
    reg [2:0] shift_counter;

    // State Transition Logic
    always @(posedge clk) begin
        if (reset) begin
            // Fix: Correctly initialize state to SHIFT and shift_counter to 0 on reset
            state <= SHIFT; // Transition to SHIFT state on reset
            shift_counter <= 0; // Initialize shift_counter to 0
        end else begin
            // Update state with next_state
            state <= next_state;
        end
    end

    // Next State Logic
    always @(*) begin
        // Determine next_state based on current state and conditions
        case (state)
            IDLE: begin
                if (reset) begin
                    next_state = SHIFT; // Transition to SHIFT on reset
                end else begin
                    next_state = IDLE; // Remain in IDLE
                end
            end
            SHIFT: begin
                if (shift_counter == 3) begin
                    next_state = IDLE; // Fix: Transition to IDLE after 4 cycles
                end else begin
                    next_state = SHIFT; // Remain in SHIFT
                end
            end
            default: next_state = IDLE; // Default state
        endcase
    end

    // Output Logic
    always @(posedge clk) begin
        // Set shift_ena based on the current state
        if (state == SHIFT) begin
            shift_ena <= 1; // Enable shift_ena in SHIFT state
            shift_counter <= shift_counter + 1; // Increment the shift_counter
        end else begin
            shift_ena <= 0; // Disable shift_ena in IDLE state
            shift_counter <= 0; // Reset shift_counter in IDLE state
        end
    end

endmodule