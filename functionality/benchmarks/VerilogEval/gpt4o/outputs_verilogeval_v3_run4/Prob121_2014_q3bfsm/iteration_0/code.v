module TopModule(
    input clk,
    input reset,
    input x,
    output reg z
);

    // Step 2: State Parameters Declaration
    parameter S0 = 3'b000;
    parameter S1 = 3'b001;
    parameter S2 = 3'b010;
    parameter S3 = 3'b011;
    parameter S4 = 3'b100;

    // Step 2: State Registers Declaration
    reg [2:0] current_state, next_state;

    // Step 3: State Transition Logic
    always @(posedge clk) begin
        if (reset) begin
            // Synchronously reset the current state to S0
            current_state <= S0;
        end else begin
            // Update current state with next state
            current_state <= next_state;
        end
    end

    // Step 4: Next State Logic
    always @(*) begin
        case (current_state)
            S0: begin
                // If current_state is S0, determine next state based on x
                if (x)
                    next_state = S1;
                else
                    next_state = S0;
            end
            S1: begin
                // If current_state is S1, determine next state based on x
                if (x)
                    next_state = S4;
                else
                    next_state = S1;
            end
            S2: begin
                // If current_state is S2, determine next state based on x
                if (x)
                    next_state = S1;
                else
                    next_state = S2;
            end
            S3: begin
                // If current_state is S3, determine next state based on x
                if (x)
                    next_state = S2;
                else
                    next_state = S1;
            end
            S4: begin
                // If current_state is S4, determine next state based on x
                if (x)
                    next_state = S4;
                else
                    next_state = S3;
            end
            default: next_state = S0; // Default case
        endcase
    end

    // Step 5: Output Logic
    always @(*) begin
        case (current_state)
            S3, S4: z = 1; // Set z to 1 if current_state is S3 or S4
            default: z = 0; // Set z to 0 for all other states
        endcase
    end

endmodule