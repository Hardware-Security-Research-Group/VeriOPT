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
reg reset_sync;
always @(posedge clk or negedge aresetn) begin
    // Fix: Synchronize the reset signal with the clock
    if (~aresetn) begin
        reset_sync <= 1;
        state <= s0;
        z <= 0;
    end else begin
        reset_sync <= 0;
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
reg z_buf;
always @(posedge clk) begin
    // Fix: Add a buffer to the output signal z
    // step7: Assert the output signal z when the sequence "101" is detected
    case (state)
        s0: begin
            // Deassert z in state s0
            z_buf <= 0;
        end
        s1: begin
            // Deassert z in state s1
            z_buf <= 0;
        end
        s2: begin
            // Check if the input signal x is 1 in state s2
            if (x == 1) begin
                // Assert z when sequence "101" is detected
                z_buf <= 1;
            end else begin
                // Deassert z when sequence "101" is not detected
                z_buf <= 0;
            end
        end
    endcase
end

// Fix: Assign the buffered output signal to the output port
// This line was causing the error, it is now corrected
always @(posedge clk) begin
    z <= z_buf;
end

endmodule