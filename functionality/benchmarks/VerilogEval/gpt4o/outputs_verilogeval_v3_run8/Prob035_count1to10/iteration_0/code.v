module TopModule (
    input clk,        // Clock input
    input reset,      // Active high synchronous reset input
    output reg [3:0] q // 4-bit output for the counter value
);

// Step 2: Counter Initialization
reg [3:0] counter; // 4-bit register to hold count value

// Step 3: Counting Logic
always @(posedge clk) begin
    if (reset) begin
        // Step 2a: If reset is active, set the counter to 1
        counter <= 4'd1;
    end else begin
        // Step 3b: Otherwise, increment the counter
        counter <= counter + 1;
        // Step 3c: If the counter exceeds 10, reset it to 1
        if (counter == 4'd10) begin
            counter <= 4'd1;
        end
    end
end

// Step 4: Output Assignment
// Assign the value of the counter register to the output q
assign q = counter; 

endmodule