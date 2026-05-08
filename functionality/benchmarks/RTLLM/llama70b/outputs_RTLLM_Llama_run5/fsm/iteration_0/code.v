// Step 1: Define the states of the Mealy FSM
// The FSM has 6 states: S0 (initial state), S1 (received 1), S2 (received 0 after 1), S3 (received 0 after 0), S4 (received 1 after 0), and S5 (received 1 after 1)
module fsm(
    input IN,
    input CLK,
    input RST,
    output reg MATCH
);

// Step 2: Determine the state transitions
// Each state will be represented by a unique binary code
parameter S0 = 3'b000;
parameter S1 = 3'b001;
parameter S2 = 3'b010;
parameter S3 = 3'b011;
parameter S4 = 3'b100;
parameter S5 = 3'b101;

// Step 3: Implement the state machine in Verilog
// Use a reg to store the current state
reg [2:0] state; // 3-bit state register
reg [2:0] next_state; // 3-bit next state register

// Step 4: Determine the next state based on the current state and input (IN)
// Use a case statement to determine the next state
always @(posedge CLK or posedge RST) begin
    // Step 5: Implement the reset logic
    // If RST is active, reset the state to S0 and MATCH to 0
    if (RST) begin
        state <= S0;
        MATCH <= 0;
    end else begin
        // Step 6: Update the current state based on the next state
        // Determine the next state based on the current state and input (IN)
        case (state)
            // Step 7: Determine the next state for S0
            S0: begin
                if (IN) begin
                    next_state = S1;
                end else begin
                    next_state = S0;
                end
            end
            // Step 8: Determine the next state for S1
            S1: begin
                if (!IN) begin
                    next_state = S2;
                end else begin
                    next_state = S1;
                end
            end
            // Step 9: Determine the next state for S2
            S2: begin
                if (!IN) begin
                    next_state = S3;
                end else begin
                    next_state = S1;
                end
            end
            // Step 10: Determine the next state for S3
            S3: begin
                if (IN) begin
                    next_state = S4;
                end else begin
                    next_state = S3;
                end
            end
            // Step 11: Determine the next state for S4
            S4: begin
                if (IN) begin
                    next_state = S5;
                end else begin
                    next_state = S2;
                end
            end
            // Step 12: Determine the next state for S5
            S5: begin
                if (IN) begin
                    next_state = S5;
                end else begin
                    next_state = S2;
                end
            end
        endcase
        // Step 13: Update the current state
        state <= next_state;
        // Step 14: Implement the output (MATCH) logic
        // Use an if statement to set MATCH = 1 when the current state is S5 and IN is 1
        if (state == S5 && IN) begin
            MATCH <= 1;
        end else begin
            MATCH <= 0;
        end
    end
end

endmodule