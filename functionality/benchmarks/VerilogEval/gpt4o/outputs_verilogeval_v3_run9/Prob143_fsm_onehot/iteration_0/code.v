module TopModule (
    input wire in,
    input wire [9:0] state,
    output reg [9:0] next_state,
    output reg out1,
    output reg out2
);

    // Step 2: State Transition Logic
    always @(*) begin
        // Initialize next_state and outputs
        next_state = 10'b0000000000;
        out1 = 0;
        out2 = 0;

        // Check the current state and determine the next state and outputs
        case (state)
            10'b0000000001: begin // S0
                if (in)
                    next_state[1] = 1; // Transition to S1
                else
                    next_state[0] = 1; // Remain in S0
            end
            10'b0000000010: begin // S1
                if (in)
                    next_state[2] = 1; // Transition to S2
                else
                    next_state[0] = 1; // Transition to S0
            end
            10'b0000000100: begin // S2
                if (in)
                    next_state[3] = 1; // Transition to S3
                else
                    next_state[0] = 1; // Transition to S0
            end
            10'b0000001000: begin // S3
                if (in)
                    next_state[4] = 1; // Transition to S4
                else
                    next_state[0] = 1; // Transition to S0
            end
            10'b0000010000: begin // S4
                if (in)
                    next_state[5] = 1; // Transition to S5
                else
                    next_state[0] = 1; // Transition to S0
            end
            10'b0000100000: begin // S5
                if (in)
                    next_state[6] = 1; // Transition to S6
                else
                    next_state[8] = 1; // Transition to S8
            end
            10'b0001000000: begin // S6
                if (in)
                    next_state[7] = 1; // Transition to S7
                else
                    next_state[9] = 1; // Transition to S9
            end
            10'b0010000000: begin // S7
                out2 = 1; // Output (0, 1)
                if (in)
                    next_state[7] = 1; // Remain in S7
                else
                    next_state[0] = 1; // Transition to S0
            end
            10'b0100000000: begin // S8
                out1 = 1; // Output (1, 0)
                if (in)
                    next_state[1] = 1; // Transition to S1
                else
                    next_state[0] = 1; // Transition to S0
            end
            10'b1000000000: begin // S9
                out1 = 1; // Output (1, 1)
                out2 = 1;
                if (in)
                    next_state[1] = 1; // Transition to S1
                else
                    next_state[0] = 1; // Transition to S0
            end
            default: begin
                // Handle multiple active states by setting next_state and outputs
                // Use bitwise OR to accumulate next_state
                if (state[0]) next_state[0] = next_state[0] | (in ? 0 : 1);
                if (state[1]) next_state[1] = next_state[1] | (in ? 1 : 0);
                if (state[2]) next_state[2] = next_state[2] | (in ? 1 : 0);
                if (state[3]) next_state[3] = next_state[3] | (in ? 1 : 0);
                if (state[4]) next_state[4] = next_state[4] | (in ? 1 : 0);
                if (state[5]) next_state[5] = next_state[5] | (in ? 1 : 0);
                if (state[6]) next_state[6] = next_state[6] | (in ? 1 : 0);
                if (state[7]) begin
                    next_state[7] = next_state[7] | (in ? 1 : 0);
                    out2 = 1;
                end
                if (state[8]) begin
                    next_state[8] = next_state[8] | (in ? 0 : 1);
                    out1 = 1;
                end
                if (state[9]) begin
                    next_state[9] = next_state[9] | (in ? 0 : 1);
                    out1 = 1;
                    out2 = 1;
                end
            end
        endcase
    end

endmodule