module signal_generator(
    input clk,
    input rst_n,
    output reg [4:0] wave
);

// Declare a register state to control the state of the waveform generation
reg [1:0] state;

// Step 3: Implement the State and Waveform Generation
always @(posedge clk or negedge rst_n) begin
    // Step 4: Handle the Reset Condition
    if (~rst_n) begin
        // On reset, clear the state register to 0 and the wave output to 0
        state <= 0;
        wave <= 0;
    end else begin
        // Implement a case statement to control the state of the waveform generation
        case (state)
            0: begin
                // Fix: Update wave output correctly when state is 0
                // If the wave output is 31, transition to state 1
                if (wave == 31) begin
                    // Update state to 1 when wave output reaches 31
                    state <= 1;
                end else begin
                    // Update wave output by incrementing it
                    wave <= wave + 1;
                end
            end
            1: begin
                // Fix: Update wave output correctly when state is 1
                // If the wave output is 0, transition to state 0
                if (wave == 0) begin
                    // Update state to 0 when wave output reaches 0
                    state <= 0;
                end else begin
                    // Update wave output by decrementing it
                    wave <= wave - 1;
                end
            end
            default: begin
                // Handle the case when the state is not 0 or 1
                state <= 0;
                wave <= 0;
            end
        endcase
    end
end

endmodule