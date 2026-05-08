module signal_generator (
    input clk,         // Clock signal for synchronous operation
    input rst_n,       // Active-low reset signal
    output reg [4:0] wave // 5-bit output waveform signal
);

// Step 2: Declare Registers
reg state; // 1-bit register to control the state of waveform generation

// Step 3: Always Block for Waveform Generation
always @(posedge clk or negedge rst_n) begin
    // Step 4: Reset Logic
    if (!rst_n) begin
        state <= 1'b0; // Set state to 0 on reset
        wave <= 5'b00000; // Set wave to 0 on reset
    end else begin
        // Step 5: Waveform Generation Logic
        case (state)
            1'b0: begin // State 0: Incrementing
                wave <= wave + 1'b1; // Increment wave by 1
                if (wave == 5'b11111) // If wave reaches 31
                    state <= 1'b1; // Change state to 1
            end
            1'b1: begin // State 1: Decrementing
                wave <= wave - 1'b1; // Decrement wave by 1
                if (wave == 5'b00000) // If wave reaches 0
                    state <= 1'b0; // Change state back to 0
            end
        endcase
    end
end

endmodule