module TopModule(
    input clk,
    input reset,
    output [3:0] q
);

// Step 1: Declare the module and its ports
// (already done in the module declaration above)

// Step 2: Define the counter variable
reg [3:0] count; // 4-bit register to store the current count value

// Step 3: Implement the counter logic
always @(posedge clk) begin
    // Check if the reset signal is high; if so, reset the count register to 0
    if (reset) begin
        // Step 5: Specify the reset condition (active high synchronous)
        count <= 4'd0; // reset count to 0
    end else begin
        // Otherwise, increment the count register by 1
        if (count == 4'd15) begin
            // Use a conditional statement to wrap the count around to 0 when it reaches 16
            count <= 4'd0; // wrap around to 0
        end else begin
            count <= count + 1; // increment count
        end
    end
end

// Step 4: Assign the output
assign q = count; // assign the value of the count register to the output port q

endmodule