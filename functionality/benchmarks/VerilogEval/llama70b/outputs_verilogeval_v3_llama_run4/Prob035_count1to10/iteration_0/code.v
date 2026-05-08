module TopModule(
    input clk,
    input reset,
    output reg [3:0] q
);

// Step 1: Declare the module and its ports
// Module TopModule declared with input clk, reset, and output q (4 bits)

// Step 2: Define the counter logic
reg [3:0] counter; // Define a 4-bit register counter

// Step 3: Implement the decade counter logic
always @(posedge clk) begin
    // Step 3: Implement the decade counter logic
    if (reset) begin // Reset logic
        // Step 5: Implement the synchronous reset logic
        counter <= 1; // Reset counter to 1
    end else if (counter == 10) begin
        // If counter is 10, reset it to 1 on the next clock cycle
        counter <= 1;
    end else begin
        // Otherwise, increment the counter value on each clock cycle
        counter <= counter + 1;
    end
end

// Step 4: Assign the output signal
always @(*) begin
    // Assign the q output signal to the current value of the counter register
    q <= counter;
end

endmodule