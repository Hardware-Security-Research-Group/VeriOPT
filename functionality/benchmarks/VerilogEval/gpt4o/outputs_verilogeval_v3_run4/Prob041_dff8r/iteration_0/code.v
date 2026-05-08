module TopModule (
    input wire clk,        // Step 2: Define input clk
    input wire reset,      // Step 2: Define input reset
    input wire [7:0] d,    // Step 2: Define 8-bit input d
    output reg [7:0] q     // Step 2: Define 8-bit output q
);

// Step 3: Declare internal register q
// This has already been done in the module interface as we declared q as an output reg

// Step 4: Implement D Flip-Flops with Synchronous Reset
always @(posedge clk) begin
    if (reset) begin
        q <= 8'b0;  // Step 4: If reset is high, set q to 0
    end else begin
        q <= d;     // Step 4: Otherwise, on positive edge of clk, set q to d
    end
end

// Step 5: End the module
endmodule