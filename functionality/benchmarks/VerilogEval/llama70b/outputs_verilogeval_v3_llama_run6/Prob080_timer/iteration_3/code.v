module TopModule(
    input clk,
    input load,
    input [9:0] data,
    output tc
);

// Define a 10-bit register to store the internal counter value
reg [9:0] counter;

// Define a 1-bit output signal tc to indicate when the counter reaches 0
reg tc_reg;

// Implementation Step 2: Load Counter Value: If load = 1, load the internal counter with the 10-bit data input
// Implementation Step 3: Decrement Counter: If load = 0, decrement the internal counter by 1
always @(posedge clk) begin
    // Load counter value when load = 1
    if (load) begin
        // Load the counter value with the 10-bit data input
        counter <= data;
        // Reset the tc output signal
        tc_reg <= 1'b0;
    end else if (counter > 10'd0) begin
        // Decrement the counter by 1
        counter <= counter - 10'd1;
        // Check if the counter has reached 0 after decrementing
        if (counter - 10'd1 == 10'd0) begin
            // Set the tc output signal to 1 when the counter reaches 0
            tc_reg <= 1'b1;
        end else begin
            // Reset the tc output signal when the counter is not 0
            tc_reg <= 1'b0;
        end
    end else begin
        // Fix: Keep the tc output signal at its current value when the counter is already 0
        // If the counter is already 0, do not decrement it further
        // and keep the tc output signal at its current value (1)
        tc_reg <= tc_reg;
    end
end

// Implementation Step 4: Assign the tc output signal
assign tc = tc_reg;

endmodule