module TopModule (
    input clk,                // Clock signal
    input areset,             // Asynchronous reset (active high)
    input load,               // Load signal (active high)
    input ena,                // Enable signal (active high)
    input [3:0] data,         // 4-bit input data
    output reg [3:0] q        // 4-bit output representing the shift register
);

    // Step 1: Asynchronous Reset Logic
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // Step 2: Reset the shift register to zero
            q <= 4'b0000;
        end else begin
            // Step 3: Synchronous Logic for Load and Enable
            if (load) begin
                // Load logic: Load data when load is high
                q <= data;
            end else if (ena) begin
                // Shift logic: Shift right when enable is high
                q <= {1'b0, q[3:1]};
            end
        end
    end

    // Note: Step 4 (Priority Logic) is implicitly handled as the load operation
    // has higher priority than the shift operation in the above logic.
    // Step 5: Output Assignment is directly handled by the register `q`.

endmodule