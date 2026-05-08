// Define the module fsm
module fsm(
    input CLK,
    input RST,
    input IN,
    output reg MATCH
);

// Step 1: Define the states of the FSM
parameter S0 = 3'b000; // initial state
parameter S1 = 3'b001; // after receiving 1
parameter S2 = 3'b010; // after receiving 0
parameter S3 = 3'b011; // after receiving 0
parameter S4 = 3'b100; // after receiving 1
parameter S5 = 3'b101; // after receiving 1

// Define the current state and next state
reg [2:0] state;
reg [2:0] next_state;

// Step 2: Determine the state transitions
always @(posedge CLK or negedge RST) begin
    // Step 4: Implement the reset logic
    if (!RST) begin
        state <= S0; // Reset the state to S0
        MATCH <= 0; // Reset the MATCH signal to 0
    end else begin
        state <= next_state; // Update the current state
    end
end

always @(*) begin
    // Define the state transitions
    case (state)
        S0: begin
            // Transition from S0 to S1 when IN = 1
            if (IN == 1) begin
                next_state <= S1;
            end else begin
                next_state <= S0;
            end
        end
        S1: begin
            // Transition from S1 to S2 when IN = 0
            if (IN == 0) begin
                next_state <= S2;
            end else begin
                next_state <= S1;
            end
        end
        S2: begin
            // Transition from S2 to S3 when IN = 0
            if (IN == 0) begin
                next_state <= S3;
            end else begin
                next_state <= S2;
            end
        end
        S3: begin
            // Transition from S3 to S4 when IN = 1
            if (IN == 1) begin
                next_state <= S4;
            end else begin
                next_state <= S3;
            end
        end
        S4: begin
            // Transition from S4 to S5 when IN = 1
            if (IN == 1) begin
                next_state <= S5;
            end else begin
                next_state <= S4;
            end
        end
        S5: begin
            // Transition from S5 to S0 when IN = 0 (to support continuous input and loop detection)
            if (IN == 0) begin
                next_state <= S0;
            end else begin
                next_state <= S5;
            end
        end
        default: begin
            next_state <= S0; // Default state
        end
    endcase
end

// Fix: Update the MATCH signal based on the current state
// We are updating the MATCH signal in a separate always block
// to ensure that it is updated correctly after the state transition has occurred
always @(posedge CLK) begin
    // Fix: Update the MATCH signal based on the current state and IN
    // MATCH is 1 when the state is S5 and IN is 1
    if (state == S5 && IN == 1) begin
        MATCH <= 1; // MATCH is 1 when the state is S5 and IN is 1
    end else begin
        MATCH <= 0; // MATCH is 0 for all other states
    end
    // Fix: Add a comment to explain the purpose of this block
    // This block is used to update the MATCH signal based on the current state and IN
end

endmodule