// Define a module for the FSM
module fsm(
    input IN,
    input CLK,
    input RST,
    output reg MATCH // Fix: Declare MATCH as a reg output
);

// Step 1: Define the states of the FSM
// Define the states of the FSM as an enumeration
enum logic [2:0] {
    S0,
    S1,
    S2,
    S3,
    S4,
    S5
} state, next_state;

// Step 2: Define the state transitions
reg [2:0] curr_state; // Define curr_state as a reg

always @(posedge CLK or posedge RST) begin
    // Step 3: Handle the reset condition
    if (RST) begin
        // Reset the state to S0 and MATCH to 0
        curr_state <= S0;
        MATCH <= 1'b0;
    end else begin
        // Step 4: Implement the FSM logic
        case (curr_state)
            S0: begin
                // Step 5: Implement the state transition from S0 to S1
                if (IN == 1'b1) begin
                    // Move to S1
                    curr_state <= S1;
                    MATCH <= 1'b0;
                end else begin
                    // Stay in S0
                    curr_state <= S0;
                    MATCH <= 1'b0;
                end
            end
            S1: begin
                // Step 6: Implement the state transition from S1 to S2
                if (IN == 1'b0) begin
                    // Move to S2
                    curr_state <= S2;
                    MATCH <= 1'b0;
                end else begin
                    // Stay in S1
                    curr_state <= S1;
                    MATCH <= 1'b0;
                end
            end
            S2: begin
                // Step 7: Implement the state transition from S2 to S3
                if (IN == 1'b0) begin
                    // Move to S3
                    curr_state <= S3;
                    MATCH <= 1'b0;
                end else begin
                    // Stay in S2
                    curr_state <= S2;
                    MATCH <= 1'b0;
                end
            end
            S3: begin
                // Step 8: Implement the state transition from S3 to S4
                if (IN == 1'b1) begin
                    // Move to S4
                    curr_state <= S4;
                    MATCH <= 1'b0;
                end else begin
                    // Stay in S3
                    curr_state <= S3;
                    MATCH <= 1'b0;
                end
            end
            S4: begin
                // Step 9: Implement the state transition from S4 to S5
                if (IN == 1'b1) begin
                    // Move to S5 and set MATCH to 1
                    curr_state <= S5;
                    MATCH <= 1'b1;
                end else begin
                    // Stay in S4
                    curr_state <= S4;
                    MATCH <= 1'b0;
                end
            end
            S5: begin
                // Step 10: Implement the state transition from S5 to S0
                if (IN == 1'b0) begin
                    // Move to S0
                    curr_state <= S0;
                    MATCH <= 1'b0;
                end else begin
                    // Stay in S5 and keep MATCH at 1
                    curr_state <= S5;
                    MATCH <= 1'b1;
                end
            end
            default: begin
                // Handle invalid state values
                // Fix: Added a default case to handle invalid state values
                curr_state <= S0;
                MATCH <= 1'b0;
            end
        endcase
    end
end

// Fix: Added an always block to handle the output MATCH
always @(*) begin
    // Fix: No changes needed in this block
end

endmodule