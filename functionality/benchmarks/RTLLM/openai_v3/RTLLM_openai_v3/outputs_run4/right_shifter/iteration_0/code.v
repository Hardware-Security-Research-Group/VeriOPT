// Module Declaration
module right_shifter (
    input clk,    // Clock signal for synchronous operations
    input d,      // 1-bit input signal to be right-shifted
    output reg [7:0] q   // 8-bit output register for the right shift result
);

    // Step 2: Initialize the Register
    // Initial block to set the initial value of the register q to 0
    initial begin
        q = 8'b0000_0000;    // Initialize q to 0
    end

    // Step 3: Implement the Always Block
    // Always block sensitive to the positive edge of the clock
    always @(posedge clk) begin
        // Step 4: Right Shift Operation
        // Perform the right shift operation by shifting q to the right by one bit
        q <= (q >> 1);      // Right shift operation

        // Assign the input signal d to the most significant bit of q
        q[7] <= d;          // Insert the new input bit d into q[7]
    end

    // Step 5: Assign Output
    // The output q is connected to the register q
    // This is implicitly done as q is declared as a reg output

endmodule