// Triangle Wave Signal Generator Module
module signal_generator (
    input clk,       // Clock signal
    input rst_n,     // Active-low reset signal
    output reg [4:0] wave  // 5-bit output waveform signal
);

    // Internal register for state control (0 for incrementing, 1 for decrementing)
    reg state;

    // Always block for wave generation and state management
    always @(posedge clk or negedge rst_n) begin
        // Step 3: Reset Logic
        if (!rst_n) begin
            wave <= 5'd0; // Reset wave to 0
            state <= 1'b0; // Reset state to 0 (incrementing)
        end else begin
            // Step 4: Waveform Generation Logic
            case (state)
                1'b0: begin
                    // State 0: Incrementing
                    if (wave == 5'd31) begin
                        state <= 1'b1; // Transition to state 1 when wave reaches 31
                    end else begin
                        wave <= wave + 5'd1; // Increment wave
                    end
                end

                1'b1: begin
                    // State 1: Decrementing
                    if (wave == 5'd0) begin
                        state <= 1'b0; // Transition to state 0 when wave reaches 0
                    end else begin
                        wave <= wave - 5'd1; // Decrement wave
                    end
                end
            endcase
        end
    end

endmodule