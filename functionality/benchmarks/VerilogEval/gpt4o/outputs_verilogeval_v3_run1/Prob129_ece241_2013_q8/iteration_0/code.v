module TopModule (
    input clk,
    input aresetn,
    input x,
    output reg z
);

    // Step 1: Define parameters for state encoding
    parameter IDLE = 2'b00;
    parameter S1 = 2'b01;
    parameter S2 = 2'b10;

    // Registers for the current and next state
    reg [1:0] current_state, next_state;

    // Step 2: State Transition Logic
    // Sequential logic for state transitions and reset
    always @(posedge clk or negedge aresetn) begin
        if (!aresetn) begin
            // Reset logic: On reset, set the state to IDLE
            current_state <= IDLE;
        end else begin
            // Update current state to next state at each clock edge
            current_state <= next_state;
        end
    end

    // Step 3: Next State Logic
    // Combinational logic to determine the next state
    always @(*) begin
        case (current_state)
            IDLE: begin
                // In IDLE state, if x is 1, transition to S1
                if (x) begin
                    next_state = S1;
                end else begin
                    next_state = IDLE;
                end
            end
            S1: begin
                // In S1 state, if x is 0, transition to S2
                if (!x) begin
                    next_state = S2;
                end else begin
                    next_state = S1;
                end
            end
            S2: begin
                // In S2 state, if x is 1, transition to S1 and assert z
                if (x) begin
                    next_state = S1;
                end else begin
                    next_state = IDLE;
                end
            end
            default: next_state = IDLE;
        endcase
    end

    // Step 4: Output Logic
    // Determine the output z based on the current state
    always @(*) begin
        z = 0;  // Default value
        if (current_state == S2 && x) begin
            // Assert z when the sequence "101" is detected
            z = 1;
        end
    end

endmodule