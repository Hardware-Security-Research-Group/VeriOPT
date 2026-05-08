module TopModule(
    input clk,        // Clock signal
    input reset,      // Synchronous reset signal (active high)
    output [9:0] q    // 10-bit output for the counter
);

// Step 2: Register Declaration
reg [9:0] counter;  // 10-bit register to store the current count value

// Step 3: Synchronous Logic for Counter
always @(posedge clk) begin
    // Step 4: Reset Logic
    if (reset) begin
        // If reset is active, reset the counter to 0
        counter <= 10'b0;
    end else begin
        // Step 5: Counting Logic
        if (counter == 10'd999) begin
            // If the counter reaches 999, wrap it back to 0
            counter <= 10'b0;
        end else begin
            // Otherwise, increment the counter
            counter <= counter + 1'd1;
        end
    end
end

// Step 6: Output Assignment
assign q = counter; // Assign the value of the counter to the output

endmodule