module TopModule(
    input clk,
    input reset,
    output reg [9:0] q
);

// Step 1: Declare the Module and Its Ports
// The module name is TopModule, and the ports are clk, reset, and q (10 bits).

// Step 2: Define the Counter Register
reg [9:0] counter; // Define a 10-bit register to store the count value.

// Step 3: Implement the Counter Logic
always @(posedge clk) begin
    // Check if the reset signal is high, and if so, reset the counter to 0.
    if (reset) begin
        // Step 5: Handle the Reset Condition
        counter <= 10'd0; // Reset the counter to 0 when the reset signal is high.
    end else if (counter == 10'd999) begin
        // If the counter has reached its maximum value (999), reset it to 0 on the next clock cycle.
        counter <= 10'd0;
    end else begin
        // Otherwise, increment the counter by 1.
        counter <= counter + 10'd1;
    end
end

// Step 4: Assign the Counter Value to the Output Port
always @(*) begin
    // Assign the value of the counter register to the output port q.
    q = counter;
end

endmodule