module TopModule(
    input clk,              // Clock signal
    input areset,           // Asynchronous reset signal
    input load,             // Load signal
    input ena,              // Enable signal for shifting
    input [3:0] data,       // 4-bit data input
    output reg [3:0] q      // 4-bit output register
);

    // Register Declaration
    // reg [3:0] q is declared as the shift register to store the current state
    // of the register. It is also the output of the module.

    // Asynchronous Reset Logic
    // This always block is triggered on the positive edge of clk or areset.
    // If areset is asserted, the shift register q is reset to 0.
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            q <= 4'b0000;  // Reset the shift register to zero
        end else begin
            // Synchronous Control Logic
            // Priority Logic: If load is high, load data into q.
            // If ena is high (and load is low), shift q to the right.
            if (load) begin
                q <= data;  // Load data into the register
            end else if (ena) begin
                q <= {1'b0, q[3:1]};  // Right shift q, q[3] becomes 0
            end
        end
    end

    // Output Assignment
    // The output q is directly assigned from the shift register q.
    // This assignment is implicit in the always block and doesn't require
    // additional code.
endmodule