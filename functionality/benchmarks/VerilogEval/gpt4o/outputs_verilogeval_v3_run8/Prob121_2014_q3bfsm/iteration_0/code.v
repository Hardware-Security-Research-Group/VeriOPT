module TopModule (
    input clk,
    input reset,
    input x,
    output reg z
);

    // Step 1: Define parameters for each state
    parameter S0 = 3'b000;
    parameter S1 = 3'b001;
    parameter S2 = 3'b010;
    parameter S3 = 3'b011;
    parameter S4 = 3'b100;

    // Step 2: Declare a register to hold the current state
    reg [2:0] current_state;
    
    // Step 3: Declare a register for the next state
    reg [2:0] next_state;

    // Step 2: State transition logic
    always @(posedge clk) begin
        // Substep 2a: On reset, set current_state to S0
        if (reset) begin
            current_state <= S0;
        end else begin
            // Substep 2b: Otherwise, update current_state to next_state
            current_state <= next_state;
        end
    end

    // Step 3: Next state logic
    always @(*) begin
        // Use a case statement for current_state
        case (current_state)
            S0: begin
                // Substep 3a: For S0
                if (x == 0)
                    next_state = S0;
                else
                    next_state = S1;
            end
            S1: begin
                // Substep 3b: For S1
                if (x == 0)
                    next_state = S1;
                else
                    next_state = S4;
            end
            S2: begin
                // Substep 3c: For S2
                if (x == 0)
                    next_state = S2;
                else
                    next_state = S1;
            end
            S3: begin
                // Substep 3d: For S3
                if (x == 0)
                    next_state = S1;
                else
                    next_state = S2;
            end
            S4: begin
                // Substep 3e: For S4
                if (x == 0)
                    next_state = S3;
                else
                    next_state = S4;
            end
            default: next_state = S0;
        endcase
    end

    // Step 4: Output logic
    always @(*) begin
        // Use a case statement for current_state
        case (current_state)
            S0, S1, S2: z = 0; // Substep 4a: For S0, S1, S2, set z to 0
            S3, S4: z = 1;     // Substep 4b: For S3, S4, set z to 1
            default: z = 0;
        endcase
    end

endmodule