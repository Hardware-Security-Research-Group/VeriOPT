module edge_detect(
    input clk,
    input rst_n,
    input a,
    output reg rise,
    output reg down
);

// Step 1: Declare the module and its ports
// (Already done in the module declaration)

// Step 2: Initialize the output signals
// Initialize the output signals rise and down to 0
reg prev_a; // Register to store the previous value of signal a
reg prev_rise; // Register to store the previous value of signal rise
reg prev_down; // Register to store the previous value of signal down

// Step 3: Detect the rising edge
// Step 4: Detect the falling edge
// Step 5: Synchronize the output signals with the clock
// Step 6: Implement the reset logic
always @(posedge clk or negedge rst_n) begin
    // Step 6: Implement the reset logic
    if (!rst_n) begin
        // Reset the output signals rise and down to 0
        rise <= 0;
        down <= 0;
        prev_a <= 0;
        prev_rise <= 0;
        prev_down <= 0;
    end else begin
        // Step 3: Detect the rising edge
        // Check if the current value of signal a is 1 and the previous value is 0
        if (a == 1 && prev_a == 0) begin
            // Rising edge detected, set rise to 1 and down to 0
            rise <= 1;
            down <= 0;
        end 
        // Step 4: Detect the falling edge
        // Check if the current value of signal a is 0 and the previous value is 1
        else if (a == 0 && prev_a == 1) begin
            // Falling edge detected, set rise to 0 and down to 1
            rise <= 0;
            down <= 1;
        end 
        // Step 5: Synchronize the output signals with the clock
        // If the current value of signal a is the same as the previous value, no edge is detected
        else begin
            // No edge detected, set both rise and down to 0
            rise <= 0;
            down <= 0;
        end
        
        // Update the previous values of signal a, rise, and down
        prev_a <= a;
        prev_rise <= rise;
        prev_down <= down;
        
        // Additional check for invalid input values
        // Check if the input signal a is not a valid binary value
        if (a != 0 && a != 1) begin
            // Handle the invalid input value, for example, by setting the output signals to 0
            rise <= 0;
            down <= 0;
        end
    end
end

// Additional timing constraint to ensure proper synchronization
always @(posedge clk) begin
    // Check if the output signals rise and down are properly synchronized with the input signal a
    if (rise == 1 && down == 1) begin
        // Handle the inconsistent output signals, for example, by setting them to 0
        rise <= 0;
        down <= 0;
    end
end

endmodule