// Module Declaration: Declare the module signal_generator with the specified input and output ports
module signal_generator(
    input clk, // Clock signal
    input rst_n, // Active-low reset signal
    output reg [4:0] wave // 5-bit output waveform signal
);

// Register Declaration: Declare the registers state and wave to control the state of the waveform generation and represent the generated waveform, respectively
reg state; // Register to control the state of the waveform generation

// Always Block: Create an always block triggered on the positive edge of the clock signal (posedge clk) or the negative edge of the reset signal (negedge rst_n)
always @(posedge clk or negedge rst_n) begin
    // Reset Condition: Check for the reset condition (~rst_n) and clear the state register to 0 and the wave register to 0
    if (~rst_n) begin
        // Reset the state and wave registers to 0
        state <= 0;
        wave <= 0;
    end else begin
        // Waveform Generation: Use a case statement based on the current state to control the waveform generation
        case (state)
            0: begin
                // If state is 0, increment the wave register by 1
                wave <= wave + 1;
                // If wave reaches 31 (wave == 31), transition the state to 1
                if (wave == 31) begin
                    state <= 1;
                end
            end
            1: begin
                // If state is 1, decrement the wave register by 1
                wave <= wave - 1;
                // If wave reaches 0 (wave == 0), transition the state back to 0
                if (wave == 0) begin
                    state <= 0;
                end
            end
        endcase
    end
end

endmodule