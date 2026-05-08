module TopModule(
    input clk,
    input reset,
    output reg [3:0] q
);

// Step 2: Define the internal signals and registers
reg [3:0] count; // 4-bit register to store the current count value

// Step 3: Implement the counter logic
always @(posedge clk) begin
    // Step 3: Check if the reset input is active high
    if (reset) begin
        // Step 4: Implement the reset logic
        count <= 4'd0; // Reset the count register to 0
    end else begin
        // Step 3: Increment the count register by 1
        if (count == 4'd15) begin
            count <= 4'd0; // Reset the count register to 0 when it reaches 15
        end else begin
            count <= count + 1; // Increment the count register by 1
        end
    end
end

// Step 5: Assign the output
always @(*) begin
    // Step 5: Assign the value of the count register to the output port q
    q <= count;
end

endmodule