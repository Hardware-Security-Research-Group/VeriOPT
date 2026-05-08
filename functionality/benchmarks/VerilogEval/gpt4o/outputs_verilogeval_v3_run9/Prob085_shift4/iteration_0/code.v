module TopModule (
    input wire clk,       // Clock signal
    input wire areset,    // Asynchronous reset (active high)
    input wire load,      // Load signal (synchronous, active high)
    input wire ena,       // Enable signal for shifting (synchronous, active high)
    input wire [3:0] data,// 4-bit input data
    output reg [3:0] q    // 4-bit output register
);

    // Always block triggered on the positive edge of clk or areset
    always @(posedge clk or posedge areset) begin
        // Step 2: Asynchronous Reset
        if (areset) begin
            // Reset shift register to zero
            q <= 4'b0000;
        end else begin
            // Synchronous operations
            // Step 3: Load Operation
            if (load) begin
                // Load data into shift register
                q <= data;
            end
            // Step 3: Enable Operation (Shift Right)
            else if (ena) begin
                // Shift right operation
                q <= {1'b0, q[3:1]};
            end
        end
    end
endmodule