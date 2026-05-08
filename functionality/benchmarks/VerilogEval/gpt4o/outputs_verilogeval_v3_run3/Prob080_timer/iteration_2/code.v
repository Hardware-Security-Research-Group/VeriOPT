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
            // Fix: Immediately set tc to 1 if loaded data is 0
            if (data == 0) begin
                tc <= 1;
            end else begin
                tc <= 0; // Reset tc if a non-zero value is loaded
            end
        end else if (counter != 0) begin
            // Countdown Condition: If load = 0, decrement the counter by 1 if not zero
            counter <= counter - 1;
            // Check if the counter has reached zero after decrement
            if (counter - 1 == 0) begin
                tc <= 1; // Set tc to 1 when the countdown reaches zero
            end else begin
                tc <= 0; // Ensure tc remains 0 otherwise
            end
        end
    end

endmodule