// Module Declaration: Declare the module signal_generator with the specified input and output ports
module signal_generator(
    input clk, // Clock signal
    input rst_n, // Active-low reset signal
    output reg [4:0] wave // 5-bit output waveform signal
);

// Register Declaration: Declare a register to control the waveform generation
reg [4:0] counter; // Register to control the waveform generation
reg direction; // Register to control the direction of the waveform

// Always Block: Create an always block triggered on the positive edge of the clock signal (posedge clk) or the negative edge of the reset signal (negedge rst_n)
always @(posedge clk or negedge rst_n) begin
    // Reset Condition: Check for the reset condition (~rst_n) and clear the counter and direction registers to 0
    if (~rst_n) begin
        // Reset the counter and direction registers to 0
        counter <= 0;
        direction <= 1; // Initialize direction to 1 (increasing)
        wave <= 0;
    end else if (posedge clk) begin
        // Fix: Update the counter and direction registers only on the positive edge of the clock signal
        // Waveform Generation: Update the counter and direction registers to generate the waveform
        if (direction == 1) begin
            // If direction is 1 (increasing), increment the counter
            if (counter == 31) begin
                // Fix: Change direction to 0 (decreasing) when counter reaches 31
                direction <= 0; // Change direction to 0 (decreasing)
            end else begin
                counter <= counter + 1;
            end
        end else begin
            // If direction is 0 (decreasing), decrement the counter
            if (counter == 0) begin
                // Fix: Change direction to 1 (increasing) when counter reaches 0
                direction <= 1; // Change direction to 1 (increasing)
            end else begin
                counter <= counter - 1;
            end
        end
        wave <= counter;
    end
end

endmodule