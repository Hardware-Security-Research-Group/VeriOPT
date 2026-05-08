module TopModule(
    input clk,
    input load,
    input [9:0] data,
    output reg tc
);

// Step 1: Define parameters and registers
parameter WIDTH = 10; // width of the counter
reg [WIDTH-1:0] counter; // internal counter value
reg [WIDTH-1:0] prev_counter; // previous counter value

// Step 2: Counter loading and decrementing
always @(posedge clk) begin
    // Step 3: Check the load signal and execute the corresponding logic
    if (load) begin
        // Load the internal counter with the 10-bit data
        counter <= data;
        // Reset the tc signal
        tc <= 0;
    end else begin
        // Step 4: Counter decrementing
        // If the load signal is low (0), decrement the internal counter by 1
        if (counter > 0) begin
            counter <= counter - 1;
        end
        // Store the current counter value in prev_counter
        // This will be used to determine when the counter reaches 0
        prev_counter <= counter;
    end
    // Step 5: Terminal Count (tc) signal generation
    // If the internal counter reaches 0, assert the tc signal
    // Fix: Only assert tc when counter reaches 0 and prev_counter is not 0
    if (counter == 0 && prev_counter != 0) begin
        // Assert the tc signal
        tc <= 1;
    end else begin
        // Deassert the tc signal
        tc <= 0;
    end
end

endmodule