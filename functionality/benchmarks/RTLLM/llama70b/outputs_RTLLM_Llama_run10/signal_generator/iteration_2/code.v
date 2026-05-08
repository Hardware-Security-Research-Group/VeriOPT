module signal_generator(
    input clk,
    input rst_n,
    output reg [4:0] wave
);

// Step 1: Module Declaration
// The module signal_generator is declared with input ports clk and rst_n, and output port wave.

// Step 2: Register Declaration
// Declare a register state to control the state of the waveform generation.
reg state;  // Declare state as a 1-bit register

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
        // Fix: Update the state variable correctly based on the current state and the value of the waveform
        if (state == 0) begin
            // Fix: Check if wave has reached its maximum value (31)
            if (wave == 31) begin
                // Update the state to 1 when wave reaches 31
                state <= 1;
            end else begin
                // Increment wave by 1 if it has not reached its maximum value
                wave <= wave + 1;
            end
        end else if (state == 1) begin
            // Fix: Check if wave has reached its minimum value (0)
            if (wave == 0) begin
                // Update the state to 0 when wave reaches 0
                state <= 0;
            end else begin
                // Decrement wave by 1 if it has not reached its minimum value
                wave <= wave - 1;
            end
        end
    end
end

// Step 4: Output Assignment
// The wave register is assigned to the output port wave.
// This is already done implicitly, but we include a comment for clarity.
// wave is already assigned to the output port wave

endmodule