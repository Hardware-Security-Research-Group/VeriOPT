// Define a module for the FSM
module fsm(
    input IN,
    input CLK,
    input RST,
    output MATCH
);

// Step 1: Define the states of the FSM
reg [2:0] state; // 3 states: S0, S1, S2, S3, S4, S5
reg [2:0] next_state;

// Step 2: Define the state transitions
always @(posedge CLK or posedge RST) begin
    // Step 3: Handle the reset condition
    if (RST) begin
        // Reset the state to S0 and MATCH to 0
        state <= 3'b000; // S0
        MATCH <= 1'b0;
    end else begin
        // Step 4: Implement the FSM logic
        case (state)
            3'b000: begin // S0
                // Step 5: Implement the state transition from S0 to S1
                if (IN == 1'b1) begin
                    // Move to S1
                    state <= 3'b001; // S1
                    MATCH <= 1'b0;
                end else begin
                    // Stay in S0
                    state <= 3'b000; // S0
                    MATCH <= 1'b0;
                end
            end
            3'b001: begin // S1
                // Step 6: Implement the state transition from S1 to S2
                if (IN == 1'b0) begin
                    // Move to S2
                    state <= 3'b010; // S2
                    MATCH <= 1'b0;
                end else begin
                    // Stay in S1
                    state <= 3'b001; // S1
                    MATCH <= 1'b0;
                end
            end
            3'b010: begin // S2
                // Step 7: Implement the state transition from S2 to S3
                if (IN == 1'b0) begin
                    // Move to S3
                    state <= 3'b011; // S3
                    MATCH <= 1'b0;
                end else begin
                    // Stay in S2
                    state <= 3'b010; // S2
                    MATCH <= 1'b0;
                end
            end
            3'b011: begin // S3
                // Step 8: Implement the state transition from S3 to S4
                if (IN == 1'b1) begin
                    // Move to S4
                    state <= 3'b100; // S4
                    MATCH <= 1'b0;
                end else begin
                    // Stay in S3
                    state <= 3'b011; // S3
                    MATCH <= 1'b0;
                end
            end
            3'b100: begin // S4
                // Step 9: Implement the state transition from S4 to S5
                if (IN == 1'b1) begin
                    // Move to S5 and set MATCH to 1
                    state <= 3'b101; // S5
                    MATCH <= 1'b1;
                end else begin
                    // Stay in S4
                    state <= 3'b100; // S4
                    MATCH <= 1'b0;
                end
            end
            3'b101: begin // S5
                // Step 10: Implement the state transition from S5 to S0
                if (IN == 1'b0) begin
                    // Move to S0
                    state <= 3'b000; // S0
                    MATCH <= 1'b0;
                end else begin
                    // Stay in S5 and keep MATCH at 1
                    state <= 3'b101; // S5
                    MATCH <= 1'b1;
                end
            end
        endcase
    end
end

endmodule