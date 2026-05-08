module TopModule(
    input clk,
    input reset,
    input slowena,
    output [3:0] q
);

// Step 1: Declare the module and its ports
// (Already done in the module declaration)

// Step 2: Define the counter variable and its properties
reg [3:0] counter; // 4-bit register to store the current count value

// Step 3: Implement the reset logic
always @(posedge clk) begin
    // Check if the reset signal is high
    if (reset) begin
        // Reset the counter to 0
        counter <= 4'd0;
    end else begin
        // Step 4: Implement the increment logic
        if (slowena) begin
            // If the counter reaches the maximum value (9), wrap around to 0
            if (counter == 4'd9) begin
                counter <= 4'd0;
            end else begin
                // Increment the counter by 1
                counter <= counter + 4'd1;
            end
        end
    end
end

// Step 5: Implement the output logic
assign q = counter; // Assign the current count value to the output port q

endmodule