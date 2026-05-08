module signal_generator(
    input clk,
    input rst_n,
    output reg [4:0] wave
);

// Step 2: Define the state register
reg state;

// Step 3: Initialize the state and waveform registers on reset
always @(posedge clk or negedge rst_n) begin
    // Step 3: On reset, clear the state register to 0 and the wave register to 0
    if (~rst_n) begin
        state <= 0;
        wave <= 0;
    end else begin
        // Step 4: Implement the state machine for waveform generation
        case (state)
            // Step 4: If the state is 0, increment the wave register by 1
            0: begin
                // Fix: Only increment the wave register if it is less than 31
                if (wave < 31) begin
                    wave <= wave + 1;
                end
                // Step 4: If the wave register reaches 31, transition the state to 1
                if (wave == 31) begin
                    // Fix: Transition the state to 1 only when the wave register reaches 31
                    state <= 1;
                end
            end
            // Step 4: If the state is 1, decrement the wave register by 1
            1: begin
                // Fix: Only decrement the wave register if it is greater than 0
                if (wave > 0) begin
                    wave <= wave - 1;
                end
                // Step 4: If the wave register reaches 0, transition the state back to 0
                if (wave == 0) begin
                    // Fix: Transition the state back to 0 only when the wave register reaches 0
                    state <= 0;
                end
            end
            // Default case to handle any other possible values of the state register
            default: begin
                // Fix: Set the state register to 0 and the wave register to 0 if the state register is invalid
                state <= 0;
                wave <= 0;
                // Fix: Add a comment to indicate that the state register is invalid
                $display("Invalid state: %d. Resetting to state 0.", state);
            end
        endcase
    end
end

endmodule