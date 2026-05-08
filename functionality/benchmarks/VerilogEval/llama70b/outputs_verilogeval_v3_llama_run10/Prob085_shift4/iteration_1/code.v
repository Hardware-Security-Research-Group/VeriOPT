module TopModule(
    input  clk,
    input  areset,
    input  load,
    input  ena,
    input  [3:0] data,
    output reg [3:0] q
);

// Fix: Removed the unnecessary reg declaration for q
// Since q is already declared as an output port, we don't need to declare it again as a reg

// Implementation Step 1: Reset Logic
// Implement the asynchronous positive edge triggered reset logic for the q register
always @(posedge clk or posedge areset) begin
    // When areset is asserted, reset the q register to zero
    if (areset) begin
        // Reset q to zero
        q <= 4'd0; // Fix: Using the output port q directly
    end else begin
        // Implementation Step 2: Load Logic
        // Implement the synchronous load logic for the q register
        if (load) begin
            // Load the data input into the q register
            q <= data; // Fix: Using the output port q directly
        end else if (ena) begin
            // Implementation Step 3: Enable Logic
            // Implement the synchronous enable logic for the shift operation
            // Implementation Step 4: Shift Register Logic
            // Implement the shift register logic to shift the q register right by one bit
            q <= {1'b0, q[3:1]}; // Shift q right by one bit, using the output port q directly
        end
    end
end

endmodule