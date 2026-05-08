module TopModule (
    input wire clk,       // Clock signal
    input wire reset,     // Synchronous active high reset
    output reg shift_ena  // Output to control shift register enable
);

    // Step 2: Define the FSM States
    parameter RESET_STATE = 2'b00;
    parameter SHIFT_STATE = 2'b01;
    parameter IDLE_STATE  = 2'b10;

    // Registers to hold current and next state
    reg [1:0] state, next_state;

    // 2-bit counter to count the number of cycles shift_ena is asserted
    reg [1:0] counter;

    // Step 3: State Transition Logic
    always @(posedge clk) begin
        if (reset) begin
            // On reset, set state to RESET_STATE
            state <= RESET_STATE;
        end else begin
            // Update state with next_state
            state <= next_state;
        end
    end

    // Step 4: Output Logic and Next State Logic
    always @(*) begin
        // Default assignments
        next_state = state;
        shift_ena = 0;

        case (state)
            RESET_STATE: begin
                // Assert shift_ena for 4 cycles on reset
                shift_ena = 1;
                next_state = SHIFT_STATE;
                counter = 2'b00; // Reset counter
            end
            SHIFT_STATE: begin
                // Assert shift_ena and count 4 cycles
                shift_ena = 1;
                if (counter == 2'b11) begin
                    next_state = IDLE_STATE; // Transition to IDLE_STATE after 4 cycles
                end
            end
            IDLE_STATE: begin
                // Keep shift_ena de-asserted
                shift_ena = 0;
                // Remain in IDLE_STATE until reset
            end
        endcase
    end

    // Step 5: Counter Logic
    always @(posedge clk) begin
        if (reset) begin
            counter <= 2'b00; // Reset counter on reset
        end else if (shift_ena) begin
            counter <= counter + 1'b1; // Increment counter when shift_ena is asserted
        end
    end

endmodule