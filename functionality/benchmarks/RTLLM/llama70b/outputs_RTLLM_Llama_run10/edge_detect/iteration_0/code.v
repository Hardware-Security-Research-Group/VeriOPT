module edge_detect(
    input clk, 
    input rst_n, 
    input a, 
    output reg rise, 
    output reg down
);

// Step 1: Declare the module (Already done in the module declaration)

// Step 2: Declare a register to store the previous value of the input signal a
reg prev_a;

// Step 3: Initialize the previous value of the input signal a and the output signals to 0 on reset
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Step 4: Reset the previous value of the input signal a and the output signals to 0
        prev_a <= 0;
        rise <= 0;
        down <= 0;
    end else begin
        // Step 5: Update the previous value of the input signal a
        prev_a <= a;
        
        // Step 6: Detect rising and falling edges in the input signal a
        if (a == 1 && prev_a == 0) begin
            // Step 7: If a rising edge is detected, set the rise output signal to 1 and reset the down output signal to 0
            rise <= 1;
            down <= 0;
        end else if (a == 0 && prev_a == 1) begin
            // Step 8: If a falling edge is detected, set the down output signal to 1 and reset the rise output signal to 0
            down <= 1;
            rise <= 0;
        end else begin
            // Step 9: If no edge is detected, reset both output signals to 0
            rise <= 0;
            down <= 0;
        end
    end
end

endmodule