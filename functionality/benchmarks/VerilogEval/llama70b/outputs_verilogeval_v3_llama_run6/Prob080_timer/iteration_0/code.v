module TopModule(
    input clk,
    input load,
    input [9:0] data,
    output tc
);

// Step 1: Define a 10-bit register to store the internal counter value
reg [9:0] counter;

// Step 1: Define a 1-bit output signal tc to indicate when the counter reaches 0
reg tc_reg;

// Step 2: Load Counter Value: If load = 1, load the internal counter with the 10-bit data input
always @(posedge clk) begin
    // Implementation Step 2: Load counter value when load = 1
    if (load) begin
        // Load the counter value with the 10-bit data input
        counter <= data;
        // Reset the tc output signal
        tc_reg <= 1'b0;
    end else begin
        // Implementation Step 3: Decrement Counter: If load = 0, decrement the internal counter by 1
        if (counter > 10'd0) begin
            // Decrement the counter by 1
            counter <= counter - 10'd1;
        end
    end
end

// Step 4: Check Terminal Count: Check if the internal counter has reached 0
always @(posedge clk) begin
    // Implementation Step 4: Check if the counter has reached 0
    if (counter == 10'd0) begin
        // Assert the tc output signal
        tc_reg <= 1'b1;
    end else begin
        // Deassert the tc output signal
        tc_reg <= 1'b0;
    end
end

// Step 5: Assign the tc output signal
assign tc = tc_reg;

endmodule