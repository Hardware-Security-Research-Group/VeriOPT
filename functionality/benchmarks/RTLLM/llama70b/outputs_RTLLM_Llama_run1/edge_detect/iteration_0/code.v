module edge_detect (
    input clk,
    input rst_n,
    input a,
    output reg rise,
    output reg down
);

// Step 1: Declare the module edge_detect with input and output ports
// The module will have 5 ports: clk, rst_n, a, rise, and down.
// The clk port will be the clock signal.
// The rst_n port will be the reset signal (active low).
// The a port will be the input signal.
// The rise port will be the output signal indicating a rising edge.
// The down port will be the output signal indicating a falling edge.

// Step 2: Declare a register to store the previous value of the input signal a
reg a_prev; // This register will be used to compare the current value of a with its previous value to detect edges.

always @(posedge clk or negedge rst_n) begin
    // Step 5: Reset the module
    if (!rst_n) begin
        // On the negative edge of the reset signal rst_n, reset the a_prev register and the output signals rise and down to 0.
        a_prev <= 0;
        rise <= 0;
        down <= 0;
    end else begin
        // Step 3: Detect rising and falling edges in the input signal a
        // On the positive edge of the clock signal clk, check if the current value of a is different from its previous value.
        if (a_prev == 0 && a == 1) begin
            // If a has risen (i.e., a_prev == 0 and a == 1), set the rise output signal to 1.
            rise <= 1;
            down <= 0;
        end else if (a_prev == 1 && a == 0) begin
            // If a has fallen (i.e., a_prev == 1 and a == 0), set the down output signal to 1.
            rise <= 0;
            down <= 1;
        end else begin
            // Otherwise, set both output signals to 0.
            rise <= 0;
            down <= 0;
        end
        
        // Step 4: Update the previous value of the input signal a
        // On the positive edge of the clock signal clk, update the a_prev register with the current value of a.
        a_prev <= a;
    end
end

endmodule