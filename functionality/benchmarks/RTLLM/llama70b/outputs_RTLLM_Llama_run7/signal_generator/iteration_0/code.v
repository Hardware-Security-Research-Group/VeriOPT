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
                wave <= wave + 1;
                // Step 4: If the wave register reaches 31, transition the state to 1
                if (wave == 31) begin
                    state <= 1;
                end
            end
            // Step 4: If the state is 1, decrement the wave register by 1
            1: begin
                wave <= wave - 1;
                // Step 4: If the wave register reaches 0, transition the state back to 0
                if (wave == 0) begin
                    state <= 0;
                end
            end
        endcase
    end
end

endmodule