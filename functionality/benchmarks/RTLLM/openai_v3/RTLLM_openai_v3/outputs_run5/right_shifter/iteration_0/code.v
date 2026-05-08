// Implementing a right shifter module in Verilog

module right_shifter (
    input clk,    // Clock signal used for synchronous operation
    input d,      // Input signal to be right-shifted
    output reg [7:0] q // Output signal representing the result of the right shift operation
);

    // Step 2: Register Initialization
    // Declare the register q to store the 8-bit output
    // Initialize the register q to 0
    initial begin
        q = 8'b0;
    end

    // Step 3: Synchronous Right Shift Operation
    // Create an always block that is triggered on the rising edge of the clk signal
    always @(posedge clk) begin
        // Inside the always block:
        // Right shift the value of q by 1 bit
        q <= (q >> 1);
        // Assign the input d to the most significant bit of q
        q[7] <= d;
    end

    // q is already a register, so it automatically represents the output

endmodule