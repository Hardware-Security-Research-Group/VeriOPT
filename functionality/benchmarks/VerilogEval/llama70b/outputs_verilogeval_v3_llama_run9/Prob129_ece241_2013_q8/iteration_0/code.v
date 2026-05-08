`timescale 1ns/1ns

module TopModule(
    input clk,
    input aresetn,
    input x,
    output reg z
);

// step1: Define the states of the finite state machine
parameter s0 = 2'd0;
parameter s1 = 2'd1;
parameter s2 = 2'd2;

// step2: Declare a register to store the current state
reg [1:0] state;

// step3: Implement the state transition logic
// step4: Implement the asynchronous reset logic
always @(posedge clk or negedge aresetn) begin
    if (~aresetn) begin
        // Reset the state to s0 and output signal z to 0
        state <= s0;
        z <= 0;
    end else begin
        // step5: Implement the sequential logic
        case (state)
            s0: begin
                // Check if the input signal x is 1, if so, transition to state s1
                if (x == 1) begin
                    state <= s1;
                end else begin
                    // Stay in state s0 if x is not 1
                    state <= s0;
                end
            end
            s1: begin
                // Check if the input signal x is 0, if so, transition to state s2
                if (x == 0) begin
                    state <= s2;
                end else begin
                    // Stay in state s1 if x is not 0
                    state <= s1;
                end
            end
            s2: begin
                // Check if the input signal x is 1, if so, transition to state s0
                if (x == 1) begin
                    state <= s0;
                end else begin
                    // Stay in state s2 if x is not 1
                    state <= s2;
                end
            end
        endcase
    end
end

// step6: Implement the output logic
always @(posedge clk) begin
    // step7: Assert the output signal z when the sequence "101" is detected
    case (state)
        s0: begin
            // Deassert z in state s0
            z <= 0;
        end
        s1: begin
            // Deassert z in state s1
            z <= 0;
        end
        s2: begin
            // Check if the input signal x is 1 in state s2
            if (x == 1) begin
                // Assert z when sequence "101" is detected
                z <= 1;
            end else begin
                // Deassert z when sequence "101" is not detected
                z <= 0;
            end
        end
    endcase
end

// step8: Add comments to explain the purpose of each section of code
// This module implements a Mealy-type finite state machine that recognizes the sequence "101" on an input signal named x.
// The output signal z is asserted to logic-1 when the sequence "101" is detected.
// The state machine has three states: s0, s1, and s2.
// The state machine is reset to state s0 and output signal z is reset to 0 when the reset signal aresetn is low.

endmodule