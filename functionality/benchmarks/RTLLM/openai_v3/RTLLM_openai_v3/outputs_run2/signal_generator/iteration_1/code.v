module signal_generator (
    input clk,         // Clock signal for synchronous operation
    input rst_n,       // Active-low reset signal
    output reg [4:0] wave // 5-bit output waveform signal
);

// Declare Registers
reg state; // 1-bit register to control the state of waveform generation

// Always Block for Waveform Generation
always @(posedge clk or negedge rst_n) begin
    // Reset Logic
    if (!rst_n) begin
        state <= 1'b0; // Set state to 0 on reset
        wave <= 5'b00000; // Set wave to 0 on reset
    end else begin
        // Waveform Generation Logic
        case (state)
            1'b0: begin // State 0: Incrementing
                if (wave == 5'b11111) begin // If wave reaches 31
                    state <= 1'b1; // Change state to 1
                end else begin
                    wave <= wave + 1'b1; // Increment wave by 1
                end
            end
            1'b1: begin // State 1: Decrementing
                if (wave == 5'b00000) begin // If wave reaches 0
                    state <= 1'b0; // Change state back to 0
                end else begin
                    wave <= wave - 1'b1; // Decrement wave by 1
                end
            end
        endcase
    end
end

endmodule