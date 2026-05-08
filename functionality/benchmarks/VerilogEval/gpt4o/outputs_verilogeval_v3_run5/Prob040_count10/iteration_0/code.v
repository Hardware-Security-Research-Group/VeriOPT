module TopModule (
    input clk,           // Input clock signal
    input reset,         // Synchronous active-high reset signal
    output reg [3:0] q   // 4-bit output representing the current count
);

    // Step 2: Register Declaration
    reg [3:0] counter;  // 4-bit register to hold the current count value

    // Step 3: Always Block for Counter Logic
    always @(posedge clk) begin
        // Substep 3a: Reset Logic
        if (reset) begin
            counter <= 4'b0000;  // If reset is active, set counter to 0
        end
        // Substep 3b: Counting Logic
        else begin
            if (counter == 4'b1001) begin
                counter <= 4'b0000;  // If counter exceeds 9, reset to 0
            end else begin
                counter <= counter + 1'b1;  // Otherwise, increment the counter
            end
        end
    end

    // Step 4: Output Assignment
    assign q = counter;  // Assign the value of the counter to the output q

endmodule