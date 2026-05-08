module up_counter8(
    input clk,
    input rst,
    output [7:0] count
);

// Step 1: Declare the module with input and output ports
// (already done in the module declaration)

// Step 2: Initialize the counter register
reg [7:0] count_reg; // Declare an 8-bit register to store the current count value

// Step 3: Implement the reset logic
// Step 4: Implement the increment logic
// Step 5: Assign the output
always @(posedge clk or posedge rst) begin
    // Step 3: Implement the reset logic
    if (rst) begin // Check if the synchronous active-high reset signal is high
        // Initialize the count_reg to 0
        count_reg <= 8'd0; 
    end else begin
        // Step 4: Implement the increment logic
        // Increment the count_reg by 1
        count_reg <= count_reg + 8'd1; 
    end
end

// Step 5: Assign the output
// Assign the count_reg value to the output port count
assign count = count_reg;

// Step 6: Ensure glitch-free operation and reliable reset behavior
// (already ensured by using a single always block and non-blocking assignments)

endmodule