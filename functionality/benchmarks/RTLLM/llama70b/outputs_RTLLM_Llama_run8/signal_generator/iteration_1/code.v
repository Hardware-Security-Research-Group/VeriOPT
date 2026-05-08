// Module Declaration: Declare the module signal_generator with the correct input and output ports
module signal_generator(
    input clk,
    input rst_n,
    output reg [4:0] wave
);

// Register Declaration: Declare the state register to control the state of the waveform generation
reg state;

// Always Block for State and Waveform Update: Triggered on the positive edge of the clock signal or the negative edge of the reset signal
always @(posedge clk or negedge rst_n) begin
    // Reset Condition: Check for the reset condition and clear the state and wave registers
    if (~rst_n) begin
        state <= 0;
        wave <= 0;
    end else begin
        // Waveform Generation: Use a case statement to control the waveform generation based on the current state
        case (state)
            0: begin
                // Fix: Check if wave has reached 31 before incrementing
                if (wave == 31) begin
                    // Transition state to 1 when wave reaches 31
                    state <= 1;
                end else begin
                    // Increment wave by 1
                    wave <= wave + 1;
                end
            end
            1: begin
                // Fix: Check if wave has reached 0 before decrementing
                if (wave == 0) begin
                    // Transition state back to 0 when wave reaches 0
                    state <= 0;
                end else begin
                    // Decrement wave by 1
                    wave <= wave - 1;
                end
            end
        endcase
    end
end

endmodule