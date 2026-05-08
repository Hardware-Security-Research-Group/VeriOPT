module TopModule(
    input clk,
    input reset,
    output [3:0] q
);

// Step 1: Initialize the counter
// Declare the register to store the count value
reg [3:0] count;

// Step 2: Implement the decade counter logic
// Create an always block that is sensitive to the positive edge of the clock
always @(posedge clk) begin
    // Step 4: Handle the reset condition
    // If the reset signal is high, reset the count register to 1
    if (reset) begin
        count <= 4'd1;
    end
    // Otherwise, increment the count register by 1 if it is less than 10
    else if (count < 4'd10) begin
        count <= count + 4'd1;
    end
    // If the count register is equal to 10, reset it to 1
    else begin
        count <= 4'd1;
    end
end

// Step 3: Assign the count value to the output q
// Assign the count register value to the output q
assign q = count;

endmodule