module signal_generator(
    input clk,
    input rst_n,
    output reg [4:0] wave
);

// Step 2: Register Declaration
reg state; // Declare a register to control the state of the waveform generation

// Step 3: Always Block for State and Waveform Generation
always @(posedge clk or negedge rst_n) begin
    // Step 3: Implement the reset condition
    if (~rst_n) begin
        // Reset the state register to 0 and the wave register to 0
        state <= 0;
        wave <= 0;
    end else begin
        // Step 4: Case Statement for Waveform Generation
        case (state)
            0: begin
                // If the state is 0, increment the wave by 1
                // Fix: Check if wave is equal to 31 before incrementing
                if (wave == 31) begin
                    // Fix: If wave is 31, transition to state 1
                    state <= 1;
                end else begin
                    // Fix: Otherwise, increment wave by 1
                    wave <= wave + 1;
                end
            end
            1: begin
                // If the state is 1, decrement the wave by 1
                // Fix: Check if wave is equal to 0 before decrementing
                if (wave == 0) begin
                    // Fix: If wave is 0, transition to state 0
                    state <= 0;
                end else begin
                    // Fix: Otherwise, decrement wave by 1
                    wave <= wave - 1;
                end
            end
        endcase
    end
end

endmodule