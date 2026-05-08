module edge_detect (
    input clk,
    input rst_n,
    input a,
    output reg rise,
    output reg down
);

// Step 1: Declare the module and its ports
// The module name is edge_detect, and it has input ports clk, rst_n, a, and output ports rise, down

// Step 2: Initialize the internal signals
reg prev_a; // Declare a reg to store the previous value of a
// Initialize the internal signals to keep track of the previous state of the input signal a

always @(posedge clk or negedge rst_n) begin
    // Step 5: Reset the internal signals and output signals
    if (!rst_n) begin
        // Reset the internal signals and output signals when the reset signal rst_n is low
        prev_a <= 1'b0;
        rise <= 1'b0;
        down <= 1'b0;
    end else begin
        // Step 3: Detect the rising and falling edges
        // Detect the rising edge by checking if the current value of a is 1 and the previous value of a is 0
        // Detect the falling edge by checking if the current value of a is 0 and the previous value of a is 1
        prev_a <= a; // Update the previous value of a
        if (a == 1'b1 && prev_a == 1'b0) begin
            // Step 4: Synchronize the output signals with the clock
            // Set the rise output signal to 1 on the positive edge of the clock signal clk when a rising edge is detected
            rise <= 1'b1;
            down <= 1'b0;
        end else if (a == 1'b0 && prev_a == 1'b1) begin
            // Step 4: Synchronize the output signals with the clock
            // Set the down output signal to 1 on the positive edge of the clock signal clk when a falling edge is detected
            rise <= 1'b0;
            down <= 1'b1;
        end else begin
            // Step 4: Synchronize the output signals with the clock
            // Set the rise and down output signals to 0 on the positive edge of the clock signal clk when no edge is detected
            rise <= 1'b0;
            down <= 1'b0;
        end
    end
end

endmodule