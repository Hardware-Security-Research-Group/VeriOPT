module signal_generator(
    input clk,
    input rst_n,
    output reg [4:0] wave
);

// Register declaration
reg [1:0] state; // state register to control the waveform generation

// Always block
always @(posedge clk or negedge rst_n) begin
    // Reset condition
    if (~rst_n) begin
        // Clear state and wave registers on reset
        state <= 0;
        wave <= 0;
    end else begin
        // Waveform generation
        case (state)
            0: begin
                // If state is 0, increment wave by 1
                // Fix: Added condition to check if wave is less than 31 before incrementing
                if (wave < 31) begin
                    wave <= wave + 1;
                end else begin
                    // Transition to state 1 if wave reaches 31
                    state <= 1;
                end
            end
            1: begin
                // If state is 1, decrement wave by 1
                // Fix: Added condition to check if wave is greater than 0 before decrementing
                if (wave > 0) begin
                    wave <= wave - 1;
                end else begin
                    // Transition to state 0 if wave reaches 0
                    state <= 0;
                end
            end
        endcase
    end
end

// Output assignment (already handled by the reg declaration)

endmodule