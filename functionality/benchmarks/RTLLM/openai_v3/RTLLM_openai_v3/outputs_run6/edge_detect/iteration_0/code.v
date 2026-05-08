module edge_detect (
    input clk,         // Clock signal
    input rst_n,       // Reset signal (active low)
    input a,           // Input signal
    output reg rise,   // Output signal indicating a rising edge
    output reg down    // Output signal indicating a falling edge
);

// Step 2: Register Declaration
reg prev_a; // Register to store the previous state of the input signal 'a'

// Step 3: Always Block for Edge Detection
always @(posedge clk or negedge rst_n) begin
    // Step 3a: Reset Condition
    if (!rst_n) begin
        prev_a <= 1'b0; // Reset prev_a to 0
        rise <= 1'b0;   // Reset rise to 0
        down <= 1'b0;   // Reset down to 0
    end else begin
        // Step 3b: Edge Detection Logic
        if (prev_a == 1'b0 && a == 1'b1) begin
            rise <= 1'b1; // Rising edge detected
        end else if (prev_a == 1'b1 && a == 1'b0) begin
            down <= 1'b1; // Falling edge detected
        end else begin
            rise <= 1'b0; // No edge detected, reset rise
            down <= 1'b0; // No edge detected, reset down
        end
        
        // Update prev_a with the current state of 'a'
        prev_a <= a;
    end
end

endmodule