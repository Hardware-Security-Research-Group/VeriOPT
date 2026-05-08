module TopModule(
    input clk,
    input load,
    input [9:0] data,
    output reg tc
);

// Step 1: Define parameters and registers
parameter WIDTH = 10; // width of the counter
reg [WIDTH-1:0] counter; // internal counter value

// Step 2: Counter loading
// If the load signal is high (1), load the internal counter with the 10-bit data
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
        // Step 5: Terminal Count (tc) signal generation
        // If the internal counter reaches 0, assert the tc signal
        if (counter == 0) begin
            tc <= 1;
        end else begin
            tc <= 0;
        end
    end
end

endmodule