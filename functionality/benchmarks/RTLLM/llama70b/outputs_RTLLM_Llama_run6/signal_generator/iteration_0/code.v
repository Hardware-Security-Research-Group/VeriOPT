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
        case (state)
            0: begin
                // If the state is 0, increment the wave register by 1
                wave <= wave + 1;
                // If the wave register reaches 31, transition the state to 1
                if (wave == 31) begin
                    state <= 1;
                end
            end
            1: begin
                // If the state is 1, decrement the wave register by 1
                wave <= wave - 1;
                // If the wave register reaches 0, transition the state back to 0
                if (wave == 0) begin
                    state <= 0;
                end
            end
        endcase
    end
end

endmodule