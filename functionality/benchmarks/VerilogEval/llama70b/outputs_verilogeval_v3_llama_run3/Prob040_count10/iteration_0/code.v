module TopModule(
    input clk,
    input reset,
    output reg [3:0] q
);

// Step 1: Define the module and its ports (already done above)

// Step 2: Declare the internal signals and registers
reg [3:0] count; // Declare a 4-bit register to store the current count value
reg [3:0] next_count; // Declare a 4-bit wire to store the next count value

// Step 3: Implement the counter logic
always @(*) begin
    // Check if the reset input is high
    if (reset) begin
        // Reset the count register to 0
        next_count = 4'd0;
    end else begin
        // Increment the count register by 1 if it is not already at its maximum value (9)
        if (count < 4'd9) begin
            next_count = count + 1;
        end else begin
            // If the count register is at its maximum value (9), reset it to 0
            next_count = 4'd0;
        end
    end
end

// Step 4: Assign the output
assign q = count; // Assign the count register to the output q

// Step 5: Implement the sequential logic
always @(posedge clk) begin
    // Check if the reset input is high
    if (reset) begin
        // Reset the count register to 0
        count <= 4'd0;
    end else begin
        // Update the count register with the next count value
        count <= next_count;
    end
end

endmodule