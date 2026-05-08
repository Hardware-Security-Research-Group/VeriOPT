module TopModule(
    input clk,
    input ar,
    input d,
    output reg q
);
// Step 1: Declare the module and its ports
// Module name: TopModule
// Input ports: clk (clock signal), ar (asynchronous reset signal), and d (data input)
// Output port: q (output signal)

// Step 2 and 4: Asynchronous reset
// The asynchronous reset signal "ar" should reset the output signal "q" to 0 immediately, 
// regardless of the clock signal "clk"
always @(posedge clk or posedge ar) begin
    // Step 2 and 4: Asynchronous reset
    if (ar) begin
        // Reset q to 0 when ar is active
        q <= 1'b0; 
    end
    // Step 3: D flip flop logic
    else begin
        // Update q with d on the positive edge of clk
        q <= d; 
    end
end

endmodule