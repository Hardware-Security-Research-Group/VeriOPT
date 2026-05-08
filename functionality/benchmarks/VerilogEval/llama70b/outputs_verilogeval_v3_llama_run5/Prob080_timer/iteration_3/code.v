module TopModule(
    input clk,
    input load,
    input [9:0] data,
    output reg tc
);

// Step 1: Declare the internal counter
reg [9:0] counter;

// Step 2: Define the initial value of the counter and its behavior
always @(posedge clk) begin
    // Step 3: Implement the load logic
    if (load) begin
        // If load = 1, load the counter with the 10-bit data
        counter <= data;
        // Deassert tc signal when loading a new value
        tc <= 1'b0; // Fix: Deassert tc signal when loading a new value
    end else if (counter > 0) begin
        // Step 4: Implement the decrement logic
        // If load = 0, decrement the counter by 1
        counter <= counter - 1; // Fix: Decrement counter by 1 when load is 0 and counter is greater than 0
    end 
end

// Step 5: Implement the terminal count (tc) logic
always @(posedge clk) begin
    // Step 6: Implement the D flip-flop
    // Update the tc output signal based on the current state of the counter
    if (load) begin
        // Fix: Deassert tc signal when loading a new value
        tc <= 1'b0;
    end else if (counter == 0) begin
        // Fix: Assert tc signal when counter reaches 0
        tc <= 1'b1;
    end else begin
        // Fix: Keep the previous value of tc when counter is not 0
        if (tc == 1'b1) begin
            // Fix: Keep tc signal high until counter is loaded again
            tc <= 1'b1;
        end else begin
            // Fix: Deassert tc signal when counter is not 0 and tc is not high
            tc <= 1'b0;
        end
    end
end

// Step 7: Combine the logic
// No additional code needed, as the logic is already combined in the always blocks

endmodule