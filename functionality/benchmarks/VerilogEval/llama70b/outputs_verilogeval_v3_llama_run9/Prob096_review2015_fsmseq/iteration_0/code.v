module TopModule(
    input  clk,
    input  reset,
    input  data,
    output reg start_shifting
);

// step1: Define the states of the finite-state machine
parameter S0 = 2'b00; // initial state, no sequence found
parameter S1 = 2'b01; // first bit of sequence (1) found
parameter S2 = 2'b10; // first two bits of sequence (11) found
parameter S3 = 2'b11; // first three bits of sequence (110) found
parameter S4 = 2'b00; // sequence (1101) found

// step1: Define the registers to store the current state and start_shifting
reg [1:0] state;
reg [1:0] next_state;

// step2: Implement the state transition logic
always @(posedge clk) begin
    // step3: Implement the reset logic
    if (reset) begin
        state <= S0; // Reset the state to S0
        start_shifting <= 0; // Reset start_shifting to 0
    end else begin
        // step4: Implement the state transition logic
        case (state)
            S0: begin
                if (data) begin
                    state <= S1; // Transition to S1 if input bit is 1
                end else begin
                    state <= S0; // Stay in S0 if input bit is 0
                end
            end
            S1: begin
                if (data) begin
                    state <= S2; // Transition to S2 if input bit is 1
                end else begin
                    state <= S0; // Transition to S0 if input bit is 0
                end
            end
            S2: begin
                if (data) begin
                    state <= S2; // Stay in S2 if input bit is 1
                end else begin
                    state <= S3; // Transition to S3 if input bit is 0
                end
            end
            S3: begin
                if (data) begin
                    state <= S2; // Transition to S2 if input bit is 1
                end else begin
                    state <= S0; // Transition to S0 if input bit is 0
                end
            end
            S4: begin
                state <= S4; // Stay in S4 until reset
            end
        endcase
    end
end

// step5: Implement the output logic
always @(*) begin
    // step6: Implement the output logic
    case (state)
        S0: start_shifting = 0; // Set start_shifting to 0 if not in S4
        S1: start_shifting = 0; // Set start_shifting to 0 if not in S4
        S2: start_shifting = 0; // Set start_shifting to 0 if not in S4
        S3: start_shifting = 0; // Set start_shifting to 0 if not in S4
        S4: start_shifting = 1; // Set start_shifting to 1 if in S4
    endcase
end

// Additional logic to handle the sequence detection
always @(posedge clk) begin
    if (state == S3 && data == 1) begin
        state <= S4; // Transition to S4 if sequence (1101) is found
    end
end

endmodule