`timescale 1ns/1ns

module signal_generator(
    input clk,         // Clock signal
    input rst_n,       // Active-low reset signal
    output reg [4:0] wave  // 5-bit output waveform
);

// State register to manage waveform generation
reg state;

// Initialize registers in an always block
always @(posedge clk or negedge rst_n) begin
    // On reset, initialize wave and state registers
    if (!rst_n) begin
        wave <= 5'b0;  // Reset wave to 0
        state <= 1'b0; // Reset state to increment mode (state 0)
    end
    else begin
        // Implement state machine for waveform generation
        case (state)
            1'b0: begin
                // Increment state: increase wave by 1
                wave <= wave + 1'b1;
                // Ensure proper transition condition to decrement state
                if (wave == 5'd31)
                    state <= 1'b1; // Transition to decrement state (state 1)
            end
            1'b1: begin
                // Decrement state: decrease wave by 1
                wave <= wave - 1'b1;
                // Ensure proper transition condition back to increment state
                if (wave == 5'd0)
                    state <= 1'b0; // Transition back to increment state (state 0)
            end
        endcase
    end
end

endmodule