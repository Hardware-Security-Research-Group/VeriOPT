module TopModule(
    input clk,
    input load,
    input [9:0] data,
    output tc
);

// Step 1: Define the module interface
// (already defined in the module declaration)

// Step 2: Define the internal counter
reg [9:0] counter; // 10-bit internal counter register

// Step 3: Implement the load logic
// Load the internal counter with the 10-bit data value when load is high
always @(posedge clk) begin
    // Step 3: Implement the load logic
    if (load) begin
        // Load the counter with the data value
        counter <= data;
    end else begin
        // Step 4: Implement the decrement logic
        // Decrement the internal counter by 1 when load is low
        if (counter > 0) begin
            counter <= counter - 1;
        end
    end
end

// Step 5: Implement the terminal count logic
// Assert the tc output signal when the counter reaches 0
assign tc = (counter == 0);

endmodule