module edge_detect (
    input clk,          // Clock signal
    input rst_n,        // Reset signal (active low)
    input a,            // Input signal
    output reg rise,    // Output signal indicating a rising edge
    output reg down     // Output signal indicating a falling edge
);

// Internal register to store the previous state of 'a'
reg prev_a;

// Step 3: Always block for edge detection and output generation
always @(posedge clk or negedge rst_n) begin
    // Step 4: Reset condition
    if (!rst_n) begin
        prev_a <= 1'b0;  // Reset prev_a to 0
        rise <= 1'b0;    // Reset rise signal to 0
        down <= 1'b0;    // Reset down signal to 0
    end else begin
        // Step 5: Edge detection logic
        // Rising edge detection
        if (prev_a == 1'b0 && a == 1'b1) begin
            rise <= 1'b1;  // Set rise signal to 1
        end else begin
            rise <= 1'b0;  // Otherwise, set rise signal to 0
        end

        // Falling edge detection
        if (prev_a == 1'b1 && a == 1'b0) begin
            down <= 1'b1;  // Set down signal to 1
        end else begin
            down <= 1'b0;  // Otherwise, set down signal to 0
        end

        // Step 6: Update prev_a with the current value of a
        prev_a <= a;
    end
end

endmodule