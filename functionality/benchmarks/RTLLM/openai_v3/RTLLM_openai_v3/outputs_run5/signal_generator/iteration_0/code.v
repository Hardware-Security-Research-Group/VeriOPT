module signal_generator (
    input clk,        // Clock signal
    input rst_n,      // Active-low reset
    output reg [4:0] wave // 5-bit output waveform
);

// Step 1: Define parameters for state labels
parameter STATE_UP = 1'b0;
parameter STATE_DOWN = 1'b1;

// Step 2: Declare a register for state
reg state;

// Step 3: Implement the always block for state and waveform generation
always @(posedge clk or negedge rst_n) begin
    // Step 4: Reset logic
    if (!rst_n) begin
        state <= STATE_UP; // On reset, set state to STATE_UP
        wave <= 5'b00000;  // On reset, set wave to 0
    end else begin
        // Step 5: Waveform generation logic
        case (state)
            STATE_UP: begin
                if (wave == 5'b11111) begin // Check if wave has reached 31
                    state <= STATE_DOWN;    // Transition to STATE_DOWN
                end else begin
                    wave <= wave + 1'b1;    // Increment wave
                end
            end
            STATE_DOWN: begin
                if (wave == 5'b00000) begin // Check if wave has reached 0
                    state <= STATE_UP;      // Transition to STATE_UP
                end else begin
                    wave <= wave - 1'b1;    // Decrement wave
                end
            end
        endcase
    end
end

endmodule