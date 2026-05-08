`timescale 1ns/1ns

// Step 1: Define the signal_generator module with specified ports
module signal_generator(
    input clk,         // Clock signal
    input rst_n,       // Active-low reset signal
    output reg [4:0] wave  // 5-bit output waveform
);

// Step 2: Declare state register to manage waveform generation
reg state;

// Step 3: Initialize registers in an always block
always @(posedge clk or negedge rst_n) begin
    // Step 4: On reset, initialize wave and state registers
    if (!rst_n) begin
        wave <= 5'b0;  // Reset wave to 0
        state <= 1'b0; // Reset state to increment mode (state 0)
    end
    else begin
        // Step 5: Implement state machine for waveform generation
        case (state)
            1'b0: begin
                // Increment state: increase wave by 1
                wave <= wave + 1'b1;
                // Check if wave reaches the maximum value of 31
                if (wave == 5'd31)
                    state <= 1'b1; // Transition to decrement state (state 1)
            end
            1'b1: begin
                // Decrement state: decrease wave by 1
                wave <= wave - 1'b1;
                // Check if wave reaches the minimum value of 0
                if (wave == 5'd0)
                    state <= 1'b0; // Transition back to increment state (state 0)
            end
        endcase
    end
end

endmodule