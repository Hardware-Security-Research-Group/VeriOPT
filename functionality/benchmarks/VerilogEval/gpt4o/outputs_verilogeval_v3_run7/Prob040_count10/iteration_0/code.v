module TopModule (
    input clk,        // Input clock signal
    input reset,      // Active high synchronous reset
    output [3:0] q    // 4-bit output representing the count
);

// Step 2: Register Declaration
// 2a. Declare a 4-bit register named 'counter' to store the count value.
reg [3:0] counter;

// Step 3: Always Block for Counting Logic
always @(posedge clk) begin
    // Step 3b: Implement synchronous reset
    if (reset) begin
        // If reset is high, set the counter to 0.
        counter <= 4'b0000;
    end else begin
        // Step 3c: Implement the counting logic
        if (counter < 4'b1001) begin
            // If the counter is less than 9, increment the counter by 1.
            counter <= counter + 4'b0001;
        end else begin
            // If the counter is 9, reset it to 0 to create a cycle from 0 to 9.
            counter <= 4'b0000;
        end
    end
end

// Step 4: Output Assignment
// 4a. Assign the value of 'counter' to the output 'q'.
assign q = counter;

endmodule