`timescale 1ns/1ns

module signal_generator (
    input clk,          // Clock signal
    input rst_n,        // Active-low reset signal
    output reg [4:0] wave  // 5-bit output waveform
);

    // Register to control the state (0: incrementing, 1: decrementing)
    reg state;

    // Always block triggered on clock positive edge or reset negative edge
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset condition: Initialize state and wave
            state <= 1'b0;
            wave <= 5'd0;
        end else begin
            // Waveform generation logic
            case (state)
                1'b0: begin
                    // Incrementing state
                    if (wave < 5'd31) begin
                        wave <= wave + 1;  // Increment wave
                    end else begin
                        // Transition to decrementing state when wave reaches 31
                        state <= 1'b1;
                    end
                end
                1'b1: begin
                    // Decrementing state
                    if (wave > 5'd0) begin
                        wave <= wave - 1;  // Decrement wave
                    end else begin
                        // Transition to incrementing state when wave reaches 0
                        state <= 1'b0;
                    end
                end
            endcase
        end
    end

endmodule