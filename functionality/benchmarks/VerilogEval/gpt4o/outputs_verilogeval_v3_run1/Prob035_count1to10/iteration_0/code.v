module TopModule(
    input clk,         // Clock signal
    input reset,       // Active high synchronous reset
    output reg [3:0] q // 4-bit output to hold the counter value
);

// Declare a 4-bit register to hold the current count value
reg [3:0] counter;

// Always block to implement synchronous logic for the counter
always @(posedge clk) begin
    if (reset) begin
        // Step 3: Check if the reset signal is active
        // If active, set the counter to 1
        counter <= 4'd1;
    end else begin
        // Step 3: Otherwise, check the current value of counter
        if (counter < 4'd10) begin
            // If less than 10, increment the counter
            counter <= counter + 4'd1;
        end else begin
            // If equal to 10, reset the counter back to 1
            counter <= 4'd1;
        end
    end
end

// Step 4: Assign the value of counter to the output q
assign q = counter;

endmodule