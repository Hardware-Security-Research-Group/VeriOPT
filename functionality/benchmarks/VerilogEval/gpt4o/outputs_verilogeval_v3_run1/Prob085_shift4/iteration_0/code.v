module TopModule (
    input wire clk,            // Clock signal
    input wire areset,         // Asynchronous reset
    input wire load,           // Load signal
    input wire ena,            // Enable signal
    input wire [3:0] data,     // 4-bit data input
    output reg [3:0] q         // 4-bit output register
);

// Step 2: Asynchronous Reset Logic
// Always block triggered by positive edge of clk or areset
always @(posedge clk or posedge areset) begin
    // Step 4: Asynchronous reset handling
    if (areset) begin
        q <= 4'b0000;          // Reset shift register to zero
    end else begin
        // Step 5: Synchronous Control Logic
        if (load) begin
            q <= data;         // Load data into shift register if load is asserted
        end else if (ena) begin
            q <= {1'b0, q[3:1]}; // Right shift with q[3] = 0
        end
        // If neither load nor ena is asserted, retain current state (no change)
    end
end

endmodule