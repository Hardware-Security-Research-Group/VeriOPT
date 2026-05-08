module signal_generator (
    input clk,
    input rst_n,
    output reg [4:0] wave
);

reg state;

// Always block to update state and wave registers
always @(posedge clk or negedge rst_n) begin
    // Reset condition
    if (~rst_n) begin
        // Reset state and wave registers to 0
        // Fix: Initialize state to 0 on reset
        state <= 0;
        wave <= 0;
    end else begin
        // Case statement to control waveform generation
        case (state)
            // State 0: Increment wave register
            0: begin
                // Fix: Check if wave register has reached its maximum value (31)
                if (wave < 31) begin
                    // Fix: Increment wave register by 1
                    wave <= wave + 1;
                end
                // Fix: Update state register to 1 when wave reaches 31
                if (wave == 31) begin
                    state <= 1;
                end
            end
            // State 1: Decrement wave register
            1: begin
                // Fix: Check if wave register has reached its minimum value (0)
                if (wave > 0) begin
                    // Fix: Decrement wave register by 1
                    wave <= wave - 1;
                end
                // Fix: Update state register to 0 when wave reaches 0
                if (wave == 0) begin
                    state <= 0;
                end
            end
            // Fix: Add default case to handle unexpected state values
            default: begin
                // Fix: Set state and wave to 0 in default case
                state <= 0;
                wave <= 0;
            end
        endcase
    end
end

endmodule