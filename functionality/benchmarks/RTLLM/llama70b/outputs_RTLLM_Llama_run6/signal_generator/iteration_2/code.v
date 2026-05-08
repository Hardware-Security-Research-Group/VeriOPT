module signal_generator(
    input clk,
    input rst_n,
    output reg [4:0] wave
);

// Step 2: Define the registers and signals
reg state; // 1-bit register to implement the state machine

// Step 3: Implement the state and waveform generation logic
always @(posedge clk or negedge rst_n) begin
    // Step 3: On reset, clear the state register to 0 and the wave register to 0
    if (~rst_n) begin
        state <= 0; // Reset state register to 0
        wave <= 0; // Reset wave signal to 0
    end else begin
        // Step 3: Use a case statement to control the waveform generation based on the current state
        case (state)
            1'b0: begin
                // Step 3: If the state is 0, increment the wave register by 1
                // Fix: Added condition to check if wave is already at maximum value
                if (wave == 31) begin
                    // Fix: Do not increment wave if it is already at maximum value
                    wave <= 31; 
                    state <= 1'b1; // Transition state to 1
                end else begin
                    wave <= wave + 1; // Increment wave by 1
                end
            end
            1'b1: begin
                // Step 3: If the state is 1, decrement the wave register by 1
                // Fix: Added condition to check if wave is already at minimum value
                if (wave == 0) begin
                    // Fix: Do not decrement wave if it is already at minimum value
                    wave <= 0; 
                    state <= 1'b0; // Transition state to 0
                end else begin
                    wave <= wave - 1; // Decrement wave by 1
                end
            end
            default: begin
                // Handle any unexpected state values
                state <= 1'b0;
                wave <= 0;
            end
        endcase
    end
end

endmodule