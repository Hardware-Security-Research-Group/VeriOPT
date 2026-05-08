module TopModule (
    input clk,
    input reset,
    output reg [3:0] q
);

// Step 2: Declare the counter register
reg [3:0] counter;

// Step 3: Use an always block triggered on the positive edge of the clk
always @(posedge clk) begin
    // Substep 3a: Check for reset condition
    if (reset) begin
        // If reset is high, set counter to 1
        counter <= 4'd1;
    end else begin
        // Substep 3b: Increment the counter
        if (counter == 4'd10) begin
            // Substep 3c: Reset counter to 1 if it reaches 10
            counter <= 4'd1;
        end else begin
            // Increment the counter
            counter <= counter + 4'd1;
        end
    end
end

// Step 4: Assign the value of counter to the output q
assign q = counter;

endmodule