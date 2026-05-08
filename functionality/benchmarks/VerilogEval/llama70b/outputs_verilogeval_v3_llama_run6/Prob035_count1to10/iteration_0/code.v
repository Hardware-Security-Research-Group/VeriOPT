module TopModule(
    input clk,
    input reset,
    output reg [3:0] q
);

// Step 2: Define the internal signals and registers
reg [3:0] count; // 4-bit register to store the current count value
parameter MAX_COUNT = 10; // parameter to represent the maximum count value

// Step 3: Implement the reset logic
always @(posedge clk) begin
    // Step 3: Implement the reset logic
    if (reset) begin // synchronous reset
        // Step 3a: Reset the count value to 1 when the reset input is high
        count <= 1;
    end else begin
        // Step 4: Implement the counting logic
        if (count == MAX_COUNT) begin
            // Step 4a: Reset the count value to 1 when it reaches the maximum count value
            count <= 1;
        end else begin
            // Step 4b: Increment the count value by 1 on each rising edge of the clock
            count <= count + 1;
        end
    end
end

// Step 5: Assign the count value to the output port
always @(*) begin
    // Step 5: Assign the current count value to the output port q (4 bits)
    q = count;
end

endmodule