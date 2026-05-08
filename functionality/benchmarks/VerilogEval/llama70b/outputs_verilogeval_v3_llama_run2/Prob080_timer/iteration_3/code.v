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

// Initialize counter and prev_counter to 0
// Fix: Initialize tc signal to 0 to avoid any potential issues
initial begin
    counter = 0;
    prev_counter = 0;
    tc = 0; // Fix: Initialize tc signal to 0
end

// Step 2: Counter loading and decrementing
// Fix: Separate counter decrementing logic and tc signal generation logic
always @(posedge clk) begin
    // Store the current counter value in prev_counter
    // Fix: Update prev_counter before updating counter
    prev_counter <= counter;
    // Step 3: Check the load signal and execute the corresponding logic
    if (load) begin
        // Load the internal counter with the 10-bit data
        counter <= data;
        // Fix: Reset tc signal when load is high
        tc <= 0; // Fix: Reset tc signal when load is high
    end else begin
        // Step 4: Counter decrementing
        // If the load signal is low (0), decrement the internal counter by 1
        if (counter > 0) begin
            counter <= counter - 1;
        end
    end
end

// Step 5: Terminal Count (tc) signal generation
// If the internal counter reaches 0, assert the tc signal
// Fix: Use separate always block for tc signal generation
always @(posedge clk) begin
    // Fix: Assert tc signal when prev_counter is greater than 0 and counter is 0
    if (prev_counter > 0 && counter == 0) begin
        // Assert the tc signal
        tc <= 1;
    end else begin
        // Deassert the tc signal
        tc <= 0;
    end
end

endmodule