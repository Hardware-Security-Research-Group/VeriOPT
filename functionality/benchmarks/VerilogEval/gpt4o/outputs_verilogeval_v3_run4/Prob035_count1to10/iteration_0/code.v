module TopModule (
    input clk,         // Clock input
    input reset,       // Active high synchronous reset input
    output reg [3:0] q // 4-bit output representing the count value
);

// Step 2: Register Declaration
reg [3:0] count; // Register to store the current count value

// Step 3: Counter Logic
always @(posedge clk) begin
    // Check if the reset is active
    if (reset) begin
        // If reset is high, set count to 1
        count <= 4'd1;
    end else begin
        // Else, perform the counting logic
        if (count < 4'd10) begin
            // Increment the counter if less than 10
            count <= count + 4'd1;
        end else begin
            // Reset the counter to 1 when it reaches 10
            count <= 4'd1;
        end
    end
end

// Step 4: Output Assignment
// Assign the current value of count to the output q
assign q = count;

endmodule