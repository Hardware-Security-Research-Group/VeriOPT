// Module TopModule with the specified interface
module TopModule(
    input clk,
    input a,
    output reg [2:0] q
);

// 3-bit register to store the counter value
reg [2:0] count;

// Initialize the counter to 4
initial begin
    count <= 3'd4; // Initialize the counter to 4
end

// Implement the counter logic
always @(posedge clk) begin
    // If the input signal (a) is high, keep the counter value
    if (a) begin
        // Keep the counter value
        count <= count;
    end 
    // If the input signal (a) is low, increment the counter
    else begin
        // If the counter is at its maximum value (7), reset it to 0
        if (count == 3'd7) begin
            // Reset the counter to 0
            count <= 3'd0;
        end 
        // Otherwise, increment the counter
        else begin
            // Increment the counter
            count <= count + 1;
        end
    end
end

// Assign the output q to the current value of the counter
assign q = count; // Assign the output q to the counter value

endmodule