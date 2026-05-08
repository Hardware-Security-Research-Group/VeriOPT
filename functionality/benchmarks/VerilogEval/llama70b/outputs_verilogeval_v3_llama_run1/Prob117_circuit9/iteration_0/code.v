// Step 1: Declare the module TopModule with the specified interface
module TopModule(
    input clk,
    input a,
    output reg [2:0] q
);

// Step 2: Determine the counter behavior and choose a counter type
// In this case, we will use a binary counter
reg [2:0] count; // 3-bit register to store the counter value

// Step 3: Implement the counter logic
// We will use a conditional statement to handle the reset and increment cases
always @(posedge clk) begin
    // Step 4: Implement the reset logic
    // If the input signal (a) is high, reset the counter to 0
    if (a) begin
        count <= 0; // Reset the counter to 0
    end 
    // Step 5: Implement the increment logic
    // If the counter is at its maximum value (7), reset it to 0
    else if (count == 7) begin
        count <= 0; // Reset the counter to 0
    end 
    // Otherwise, increment the counter
    else begin
        count <= count + 1; // Increment the counter
    end
end

// Step 6: Assign the output q to the current value of the counter
assign q = count; // Assign the output q to the counter value

endmodule