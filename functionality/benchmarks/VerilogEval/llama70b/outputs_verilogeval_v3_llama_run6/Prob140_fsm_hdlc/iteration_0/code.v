module TopModule(
    input clk,
    input reset,
    input in,
    output disc,
    output flag,
    output err
);

// step1: Declare the module TopModule with the specified input and output ports
// (already done above)

// step2: Define the states of the finite state machine
parameter S0 = 3'b000; // Initial state or no consecutive 1s
parameter S1 = 3'b001; // One consecutive 1
parameter S2 = 3'b010; // Two consecutive 1s
parameter S3 = 3'b011; // Three consecutive 1s
parameter S4 = 3'b100; // Four consecutive 1s
parameter S5 = 3'b101; // Five consecutive 1s (discard bit)
parameter S6 = 3'b110; // Six consecutive 1s (flag)
parameter S7 = 3'b111; // Seven or more consecutive 1s (error)

reg [2:0] state; // Current state of the finite state machine
reg [2:0] next_state; // Next state of the finite state machine

// step3: Implement the state transition logic
always @(*) begin
    // Determine the next state based on the current state and the input bit
    case (state)
        S0: begin
            if (in == 1'b0) next_state = S0;
            else next_state = S1;
        end
        S1: begin
            if (in == 1'b0) next_state = S0;
            else next_state = S2;
        end
        S2: begin
            if (in == 1'b0) next_state = S0;
            else next_state = S3;
        end
        S3: begin
            if (in == 1'b0) next_state = S0;
            else next_state = S4;
        end
        S4: begin
            if (in == 1'b0) next_state = S0;
            else next_state = S5;
        end
        S5: begin
            if (in == 1'b0) next_state = S0;
            else next_state = S6;
        end
        S6: begin
            if (in == 1'b0) next_state = S0;
            else next_state = S7;
        end
        S7: begin
            if (in == 1'b0) next_state = S0;
            else next_state = S7;
        end
    endcase
end

// step4: Implement the output logic
always @(*) begin
    // Assert the output signals based on the current state
    case (state)
        S0, S1, S2, S3, S4: begin
            disc = 1'b0;
            flag = 1'b0;
            err = 1'b0;
        end
        S5: begin
            disc = 1'b1;
            flag = 1'b0;
            err = 1'b0;
        end
        S6: begin
            disc = 1'b0;
            flag = 1'b1;
            err = 1'b0;
        end
        S7: begin
            disc = 1'b0;
            flag = 1'b0;
            err = 1'b1;
        end
    endcase
end

// step5: Implement the reset logic
always @(posedge clk or posedge reset) begin
    // Reset the state to S0 when the reset signal is active high
    if (reset == 1'b1) state = S0;
    // Update the state on the positive edge of the clock
    else state = next_state;
end

// step6: Implement the sequential logic
// (already done above)

endmodule