module TopModule(
    input  clk,
    input  load,
    input  [9:0] data,
    output reg tc
);

// Step 1: Define the internal counter
reg [9:0] counter;

// Step 2: Implement the counter loading and decrement logic
always @(posedge clk) begin
    // Step 3: Load the internal counter with the 10-bit data when load = 1
    if (load) begin
        // Load the counter with the data
        counter <= data;
        // Reset the tc signal
        tc <= 0; // Fix: Reset tc signal when loading new value
    end else if (counter > 0) begin
        // Step 4: Decrement the internal counter by 1 when load = 0
        counter <= counter - 1; // Fix: Decrement counter by 1 at each clock cycle
        // Step 5: Assert the tc output signal when the internal counter reaches 0
        if (counter - 1 == 0) begin
            // Fix: Assert tc signal when counter reaches 0 and load is 0
            tc <= 1;
        end else begin
            // Fix: Deassert tc signal when counter is not 0 or load is 1
            tc <= 0;
        end
    end else begin
        // Fix: Deassert tc signal when counter is 0 and load is 0
        tc <= 0;
    end
end

endmodule