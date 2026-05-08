module signal_generator (
    input clk,          // Clock signal
    input rst_n,        // Active-low reset signal
    output reg [4:0] wave // 5-bit output waveform signal
);

    // Step 2: Register Initialization
    reg state; // 1-bit register to control the state of waveform generation

    // Step 3: Reset Logic and Step 4: Waveform Generation Logic
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset condition: Clear the state and wave registers
            state <= 1'b0;
            wave <= 5'd0;
        end else begin
            // Step 4: Waveform Generation Logic
            case (state)
                1'b0: begin
                    // Increment Mode
                    wave <= wave + 1'b1;
                    if (wave == 5'd31) begin
                        // Transition to Decrement Mode if wave reaches 31
                        state <= 1'b1;
                    end
                end

                1'b1: begin
                    // Decrement Mode
                    wave <= wave - 1'b1;
                    if (wave == 5'd0) begin
                        // Transition to Increment Mode if wave reaches 0
                        state <= 1'b0;
                    end
                end
            endcase
        end
    end

endmodule