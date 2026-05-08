module edge_detect (
    input clk,
    input rst_n,
    input a,
    output reg rise,
    output reg down
);

// Step 1: Declare the module (already done above)

// Step 2: Declare a register to store the previous value of the input signal a
reg prev_a;

// Step 3: Initialize the previous value of the input signal a on reset
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Step 4: Reset the previous value of the input signal a and the output signals
        prev_a <= 0;
        rise <= 0;
        down <= 0;
    end else begin
        // Step 5: Update the previous value of the input signal a
        prev_a <= a;
        
        // Step 6: Detect rising and falling edges
        if (a && !prev_a) begin
            // Step 7: Set the rise output signal to 1 if a rising edge is detected
            rise <= 1;
            down <= 0;
        end else if (!a && prev_a) begin
            // Step 8: Set the down output signal to 1 if a falling edge is detected
            rise <= 0;
            down <= 1;
        end else begin
            // Step 9: Reset the output signals if no edge is detected
            rise <= 0;
            down <= 0;
        end
    end
end

endmodule