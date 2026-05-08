module TopModule (
    input clk,           // Input clock signal
    input reset,         // Active high synchronous reset
    output reg [3:0] q   // 4-bit output for the counter
);

// Step 2: Register Declaration
// Declare a 4-bit register to store the current count value
reg [3:0] count;

// Step 3: Synchronous Reset and Counting Logic
always @(posedge clk) begin
    if (reset) begin
        // Reset Logic: Set count to 1 when reset is high
        count <= 4'b0001;
    end else begin
        // Counting Logic: Increment count
        count <= count + 1;
        // Check if count has reached 10, and reset to 1 if true
        if (count == 4'b1010) begin
            count <= 4'b0001;
        end
    end
end

// Step 4: Output Assignment
// Assign the current count value to the output q
assign q = count;

endmodule