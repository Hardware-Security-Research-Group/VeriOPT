module TopModule (
    input clk,          // Clock input
    input reset,        // Active high synchronous reset input
    output [9:0] q      // 10-bit output
);

// Step 2: Register Declaration
reg [9:0] counter;      // 10-bit register to store the counter value

// Step 3: Counter Logic
always @(posedge clk) begin
    // Check if reset is active
    if (reset) begin
        // If reset is active, set counter to 0
        counter <= 10'd0;
    end else begin
        // If counter reaches 999, reset it to 0
        if (counter == 10'd999) begin
            counter <= 10'd0;
        end else begin
            // Otherwise, increment the counter by 1
            counter <= counter + 10'd1;
        end
    end
end

// Step 4: Output Assignment
assign q = counter;     // Assign the counter value to output q

endmodule