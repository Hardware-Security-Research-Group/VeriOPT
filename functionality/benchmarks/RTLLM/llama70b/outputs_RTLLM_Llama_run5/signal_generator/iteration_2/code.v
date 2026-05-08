module signal_generator(
    input clk,
    input rst_n,
    output reg [4:0] wave
);

// Step 1: Declare the state register
reg state;

// Step 2: Implement the always block
always @(posedge clk or negedge rst_n) begin
    // Step 3: Implement the reset logic
    if (~rst_n) begin
        // Reset the state and wave registers to 0
        // Fix: Explicitly initialize the state and wave registers to 0 on reset
        state <= 0;
        wave <= 0;
    end else begin
        // Step 4: Implement the waveform generation logic
        case (state)
            0: begin
                // If state is 0, increment the wave register by 1
                // Fix: Check if wave has reached the maximum value of 31 before incrementing
                if (wave < 31) begin
                    wave <= wave + 1;
                end
                // If wave reaches 31, transition the state to 1
                if (wave == 31) begin
                    state <= 1;
                end
            end
            1: begin
                // If state is 1, decrement the wave register by 1
                // Fix: Check if wave has reached the minimum value of 0 before decrementing
                if (wave > 0) begin
                    wave <= wave - 1;
                end
                // If wave reaches 0, transition the state back to 0
                if (wave == 0) begin
                    state <= 0;
                end
            end
            default: begin
                // Fix: Add a default case to handle unknown or X values of the state variable
                // Set the state to 0 in case of unknown or X values
                state <= 0;
            end
        endcase
    end
end

endmodule