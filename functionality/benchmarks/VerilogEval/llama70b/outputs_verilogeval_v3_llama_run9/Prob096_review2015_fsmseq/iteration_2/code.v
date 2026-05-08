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

// step2: Implement the state transition logic with asynchronous reset
always @(posedge clk or negedge reset) begin
    // step3: Implement the asynchronous reset logic
    if (!reset) begin // Fix: Changed to asynchronous reset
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
                    state <= S4; // Transition to S4 if input bit is 0
                end
            end
            S4: begin
                state <= S4; // Stay in S4
            end
        endcase
    end
end

// step5: Implement the output logic
always @(*) begin
    // step6: Implement the output logic
    if (state == S4) begin // Fix: Set start_shifting to 1 only when in S4
        start_shifting = 1;
    end else begin
        start_shifting = 0;
    end
end

endmodule