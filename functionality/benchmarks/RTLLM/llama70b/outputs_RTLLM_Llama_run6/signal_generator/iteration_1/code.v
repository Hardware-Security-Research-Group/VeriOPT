module signal_generator(
    input clk,
    input rst_n,
    output reg [4:0] wave
);

// Step 2: Register Declaration
reg state;

// Step 3: Always Block
always @(posedge clk or negedge rst_n) begin
    // Step 4: Reset Logic
    if (~rst_n) begin
        // Reset the state and wave registers to 0
        state <= 0;
        wave <= 0;
    end else begin
        // Step 5: Waveform Generation
        // Fix: Use a state machine to control the wave register
        case (state)
            0: begin
                // If the wave register is not at its maximum value, increment it
                if (wave == 31) begin
                    // Fix: Transition to state 1 when wave reaches its maximum value
                    wave <= wave; // No change
                    state <= 1;
                end else begin
                    // Fix: Increment wave register
                    wave <= wave + 1;
                    state <= 0; // Stay in state 0
                end
            end
            1: begin
                // If the wave register is not at its minimum value, decrement it
                if (wave == 0) begin
                    // Fix: Transition to state 0 when wave reaches its minimum value
                    wave <= wave; // No change
                    state <= 0;
                end else begin
                    // Fix: Decrement wave register
                    wave <= wave - 1;
                    state <= 1; // Stay in state 1
                end
            end
        endcase
    end
end

endmodule