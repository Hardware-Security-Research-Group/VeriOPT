module TopModule(
    input clk,
    input a,
    output reg [2:0] q
);

// Step 2: Initialize Registers
initial begin
    q = 3'b100; // Initialize q to 4
end

// Step 3: Sequential Logic
always @(posedge clk) begin
    // Check the value of input 'a'
    if (a) begin
        // Step 3a: If 'a' is high, maintain q at 4
        q <= 3'b100; // Maintain q at 4
    end else begin
        // Step 3b: If 'a' is low, increment q
        if (q == 3'b110) begin
            // Step 3c: Reset q to 0 after reaching 6
            q <= 3'b000; // Reset q to 0
        end else begin
            // Increment q
            q <= q + 1;
        end
    end
end

// Note: Step 4 is inherently handled by the always block which assigns q value

endmodule