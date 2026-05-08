module signal_generator (
    input wire clk,           // Clock signal
    input wire rst_n,         // Active-low reset signal
    output reg [4:0] wave     // 5-bit output waveform signal
);

    // Declare state register
    reg state; // 1-bit state register to control increment/decrement

    // Always block for waveform generation
    always @(posedge clk or negedge rst_n) begin
        // Reset Logic
        if (!rst_n) begin
            // On reset, clear state and waveform
            wave <= 5'd0;
            state <= 1'b0;
        end else begin
            // State Machine for Waveform Generation
            case (state)
                1'b0: begin
                    // State 0: Incrementing the waveform
                    if (wave < 5'd31) begin
                        wave <= wave + 1; // Increment wave
                    end else begin
                        state <= 1'b1; // Transition to decrementing state
                    end
                end
                1'b1: begin
                    // State 1: Decrementing the waveform
                    if (wave > 5'd0) begin
                        wave <= wave - 1; // Decrement wave
                    end else begin
                        state <= 1'b0; // Transition back to incrementing state
                    end
                end
            endcase
        end
    end

endmodule