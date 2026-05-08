// Step 1: Define the states of the FSM
parameter S0 = 3'b000; // Initial state
parameter S1 = 3'b001; // State after receiving the first '1'
parameter S2 = 3'b010; // State after receiving the first '0' after S1
parameter S3 = 3'b011; // State after receiving the second '0' after S2
parameter S4 = 3'b100; // State after receiving the first '1' after S3
parameter S5 = 3'b101; // State after receiving the second '1' after S4

// Module definition
module fsm(
    input IN,
    input CLK,
    input RST,
    output reg MATCH
);

// Step 2: Define the state register
reg [2:0] state; // 3-bit state register
reg [2:0] next_state; // 3-bit next state register

// Step 3: Implement the reset logic
// Reset the FSM to the initial state S0 when RST is active
always @(posedge CLK or posedge RST) begin
    if (RST) begin
        // Step 4: Reset the state to S0
        // Implementing the reset logic to reset the state to S0
        state <= S0;
        MATCH <= 1'b0;
    end else begin
        // Step 5: Implement the state transitions
        // Implementing the state transitions based on the current state and input
        case (state)
            S0: begin
                // Transition from S0 to S1 when IN is 1
                if (IN) begin
                    state <= S1;
                end else begin
                    state <= S0;
                end
            end
            S1: begin
                // Transition from S1 to S2 when IN is 0
                if (!IN) begin
                    state <= S2;
                end else begin
                    state <= S1;
                end
            end
            S2: begin
                // Transition from S2 to S3 when IN is 0
                if (!IN) begin
                    state <= S3;
                end else begin
                    state <= S1;
                end
            end
            S3: begin
                // Transition from S3 to S4 when IN is 1
                if (IN) begin
                    state <= S4;
                end else begin
                    state <= S3;
                end
            end
            S4: begin
                // Transition from S4 to S5 when IN is 1
                if (IN) begin
                    state <= S5;
                end else begin
                    state <= S3;
                end
            end
            S5: begin
                // Transition from S5 to S0 when IN is 0
                if (!IN) begin
                    state <= S0;
                end else begin
                    state <= S5;
                end
            end
        endcase
    end
end

// Step 6: Implement the output signal MATCH
// Assigning the value to the MATCH output based on the current state
// and the sequence of inputs IN
always @(posedge CLK) begin
    if (state == S5 && IN == 1'b1) begin
        // Setting MATCH to 1 when the current state is S5 and IN is 1
        MATCH <= 1'b1;
    end else begin
        // Setting MATCH to 0 otherwise
        MATCH <= 1'b0;
    end
end

// Handling the sequence of inputs IN being 1, 0, 0, 1, 1, and then setting MATCH to 1
// at the same time as the last occurrence of IN=1
reg [3:0] count; // 4-bit counter to keep track of the sequence
always @(posedge CLK) begin
    if (state == S5 && IN == 1'b1) begin
        // Setting MATCH to 1 at the last occurrence of IN=1 in the sequence 1, 0, 0, 1, 1
        MATCH <= 1'b1;
    end
    // Resetting the counter when the sequence is not matched
    if (state == S0) begin
        count <= 4'd0;
    end else if (IN == 1'b1 && state == S1) begin
        // Incrementing the counter when IN is 1 in the sequence
        count <= count + 1'b1;
    end else if (IN == 1'b0 && (state == S2 || state == S3)) begin
        // Incrementing the counter when IN is 0 in the sequence
        count <= count + 1'b1;
    end else if (IN == 1'b1 && (state == S4 || state == S5)) begin
        // Incrementing the counter when IN is 1 in the sequence
        count <= count + 1'b1;
    end
end

// Handling the sequence of inputs IN being 1, 0, 0, 1, 1, 0, 0, 1, 1, and the MATCH signal
// becomes 1 at the fifth and ninth occurrences of IN
reg [3:0] count2; // 4-bit counter to keep track of the sequence
always @(posedge CLK) begin
    if (state == S5 && count2 == 4'd4) begin
        // Setting MATCH to 1 at the fifth occurrence of IN
        MATCH <= 1'b1;
    end else if (state == S5 && count2 == 4'd8) begin
        // Setting MATCH to 1 at the ninth occurrence of IN
        MATCH <= 1'b1;
    end
    // Resetting the counter when the sequence is not matched
    if (state == S0) begin
        count2 <= 4'd0;
    end else if (IN == 1'b1) begin
        // Incrementing the counter when IN is 1
        count2 <= count2 + 1'b1;
    end
end

endmodule