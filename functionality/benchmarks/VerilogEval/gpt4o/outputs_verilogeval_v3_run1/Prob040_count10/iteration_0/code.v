module TopModule (
    input clk,        // Input clock signal
    input reset,      // Active high synchronous reset
    output reg [3:0] q // 4-bit output representing the current count
);

// Step 2: Register Declaration
// Declare a 4-bit register to hold the current count value
reg [3:0] count;

// Step 3: Synchronous Logic for Counter
// Always block triggered on the positive edge of the clock
always @(posedge clk) begin
    // Substep 3a: Check for reset condition
    if (reset) begin
        // Reset the count to 0 when reset is active
        count <= 4'b0000;
    end else begin
        // Substep 3b: Normal Counting
        if (count < 4'b1001) begin
            // Increment the count if it's less than 9
            count <= count + 1;
        end else begin
            // Reset the count to 0 when it reaches 9
            count <= 4'b0000;
        end
    end
end

// Step 4: Output Assignment
// Assign the value of the count register to the output q
assign q = count;

endmodule