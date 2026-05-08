module TopModule (
    input clk,          // Clock signal
    input load,         // Load signal
    input [9:0] data,   // 10-bit data input for loading the counter
    output reg tc       // Terminal count output
);

    // 10-bit register to hold the current count value
    reg [9:0] counter;

    // Always block for sequential logic, triggered on the positive edge of the clock
    always @(posedge clk) begin
        // Step 2: Counter Logic
        if (load) begin
            // Load Condition: If load = 1, load the counter with the data value
            counter <= data;
        end else if (counter != 0) begin
            // Countdown Condition: If load = 0, decrement the counter by 1 if not zero
            counter <= counter - 1;
        end
        // Step 3: Terminal Count Logic
        // Set tc to 1 if the counter has reached zero
        tc <= (counter == 0);
    end

endmodule