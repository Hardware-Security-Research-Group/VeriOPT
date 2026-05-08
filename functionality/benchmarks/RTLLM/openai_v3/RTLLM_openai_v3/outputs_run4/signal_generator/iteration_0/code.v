module signal_generator (
    input wire clk,           // Clock signal
    input wire rst_n,         // Active-low reset signal
    output reg [4:0] wave     // 5-bit output waveform signal
);

    // Step 2: Declare state register
    reg state; // 1-bit state register to control increment/decrement

    // Step 3: Always block for waveform generation
    always @(posedge clk or negedge rst_n) begin
        // Step 4: Reset Logic
        if (!rst_n) begin
            // On reset, clear state and waveform
            wave <= 5'd0;
            state <= 1'b0;
        end else begin
            // Step 5: State Machine for Waveform Generation
            case (state)
                1'b0: begin
                    // State 0: Incrementing the waveform
                    wave <= wave + 1;
                    if (wave == 5'd31) begin
                        // Transition to decrementing state
                        state <= 1'b1;
                    end
                end
                1'b1: begin
                    // State 1: Decrementing the waveform
                    wave <= wave - 1;
                    if (wave == 5'd0) begin
                        // Transition back to incrementing state
                        state <= 1'b0;
                    end
                end
            endcase
        end
    end

endmodule