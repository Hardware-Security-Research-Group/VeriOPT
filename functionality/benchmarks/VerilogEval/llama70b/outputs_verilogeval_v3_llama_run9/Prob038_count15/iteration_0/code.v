// Step 1: Declare the module TopModule with the specified interface
module TopModule (
    input  clk,
    input  reset,
    output [3:0] q
);

// Step 2: Declare the registers
reg [3:0] q; // 4-bit register to store the counter value

// Step 3: Implement the reset logic
// Step 4: Implement the counting logic
always @(posedge clk or posedge reset) begin
    // Step 3: Check if the reset input is active high
    if (reset) begin
        // Reset the counter value to 0
        q <= 4'd0;
    end else begin
        // Step 4: Increment the counter value on the positive edge of the clock clk
        // Use a conditional statement to check if the counter value has reached 15
        if (q == 4'd15) begin
            // Reset the counter value to 0
            q <= 4'd0;
        end else begin
            // Increment the counter value
            q <= q + 1;
        end
    end
end

// Step 5: Implement the output logic
// Assign the counter value to the output port q
assign q = q;

endmodule