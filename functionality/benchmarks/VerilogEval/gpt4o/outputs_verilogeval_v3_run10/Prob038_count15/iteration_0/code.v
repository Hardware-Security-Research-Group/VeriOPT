module TopModule (
    input clk,
    input reset,
    output reg [3:0] q
);

    // Step 2: Declare Internal Registers
    reg [3:0] counter; // 4-bit register to store the count value

    // Step 3: Implement the Counter Logic
    always @(posedge clk) begin
        // Substep 3a: Check if the reset signal is high
        if (reset) begin
            // Reset the counter to 0
            counter <= 4'b0000;
        end else begin
            // Substep 3b: Increment the counter by 1
            counter <= counter + 1;
        end
    end

    // Step 4: Assign the Counter Value to Output
    always @(*) begin
        q = counter;
    end

endmodule