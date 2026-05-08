module signal_generator(
    input clk,
    input rst_n,
    output reg [4:0] wave
);

// step 2: Register declaration
reg [1:0] state; // state register to control the waveform generation

// step 3: Always block
always @(posedge clk or negedge rst_n) begin
    // step 4: Reset condition
    if (~rst_n) begin
        // Clear state and wave registers on reset
        state <= 0;
        wave <= 0;
    end else begin
        // step 5: Waveform generation
        case (state)
            0: begin
                // If state is 0, increment wave by 1
                wave <= wave + 1;
                // Transition to state 1 if wave reaches 31
                if (wave == 31) begin
                    state <= 1;
                end else begin
                    state <= 0;
                end
            end
            1: begin
                // If state is 1, decrement wave by 1
                wave <= wave - 1;
                // Transition to state 0 if wave reaches 0
                if (wave == 0) begin
                    state <= 0;
                end else begin
                    state <= 1;
                end
            end
            default: begin
                state <= 0;
                wave <= 0;
            end
        endcase
    end
end

// step 6: Output assignment (already handled by the reg declaration)

endmodule