module up_counter8(
    input clk,
    input rst,
    output [7:0] count
);

// Step 1: Declare the module and input/output ports
// (already done in the module declaration above)

// Step 2: Initialize the counter register
reg [7:0] count_reg; // Declare an 8-bit register to store the current count value

// Step 3: Implement the synchronous increment logic
always @(posedge clk) begin
    // Check if the reset signal rst is high, and if so, reset the count_reg to 0
    if (rst) begin
        count_reg <= 8'd0; // Reset the counter register to 0
    end else begin
        // Otherwise, increment the count_reg by 1
        count_reg <= count_reg + 1; // Increment the counter register
    end
end

// Step 4: Assign the output port
// Assign the value of count_reg to the output port count[7:0]
assign count = count_reg; // Assign the counter register to the output port

// Step 5: Ensure glitch-free operation and reliable reset behavior
// This is ensured by using a synchronous reset and a glitch-free assignment
// (already done in the always block and assign statement above)

endmodule