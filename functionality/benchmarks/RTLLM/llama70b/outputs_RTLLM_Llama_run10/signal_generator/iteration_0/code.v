module signal_generator(
    input clk,
    input rst_n,
    output reg [4:0] wave
);

// Step 1: Module Declaration
// The module signal_generator is declared with input ports clk and rst_n, and output port wave.

// Step 2: Register Declaration
// Declare a register state to control the state of the waveform generation.
reg state;

// Step 3: Always Block for State and Waveform Generation
// Create an always block that is triggered on the positive edge of the clock signal (posedge clk) or the negative edge of the reset signal (negedge rst_n).
always @(posedge clk or negedge rst_n) begin
    // Step 3: Implement the reset condition
    // If rst_n is 0, clear the state register to 0 and the wave register to 0.
    if (~rst_n) begin
        state <= 0;
        wave <= 0;
    end else begin
        // Implement the waveform generation using a case statement based on the current state
        case (state)
            0: begin
                // If state is 0, increment the wave by 1.
                wave <= wave + 1;
                // If wave reaches 31, transition the state to 1.
                if (wave == 31) begin
                    state <= 1;
                end
            end
            1: begin
                // If state is 1, decrement the wave by 1.
                wave <= wave - 1;
                // If wave reaches 0, transition the state back to 0.
                if (wave == 0) begin
                    state <= 0;
                end
            end
        endcase
    end
end

endmodule