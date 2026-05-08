module TopModule (
    input clk,         // Input: Clock signal
    input reset,       // Input: Synchronous reset signal (active high)
    output reg [9:0] q // Output: 10-bit counter value
);

// Step 2: Declare internal registers
reg [9:0] counter; // A 10-bit register to hold the current count value

// Step 3: Implement the counter logic
always @(posedge clk) begin
    if (reset) begin
        // Reset logic: set counter to 0
        counter <= 10'd0;
    end else begin
        // Counting logic: increment counter or reset if at 999
        if (counter == 10'd999) begin
            counter <= 10'd0; // Reset counter to 0
        end else begin
            counter <= counter + 1; // Increment counter
        end
    end
end

// Step 4: Assign output
assign q = counter; // Assign the value of counter to the output q

endmodule