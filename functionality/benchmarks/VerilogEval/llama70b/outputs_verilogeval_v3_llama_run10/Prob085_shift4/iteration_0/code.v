module TopModule(
    input  clk,
    input  areset,
    input  load,
    input  ena,
    input  [3:0] data,
    output [3:0] q
);

// Define a 4-bit register q to store the contents of the shift register
reg [3:0] q;

// Implementation Step 1: Reset Logic
// Implement the asynchronous positive edge triggered reset logic for the q register
always @(posedge clk or posedge areset) begin
    // When areset is asserted, reset the q register to zero
    if (areset) begin
        // Reset q to zero
        q <= 4'd0;
    end else begin
        // Implementation Step 2: Load Logic
        // Implement the synchronous load logic for the q register
        if (load) begin
            // Load the data input into the q register
            q <= data;
        end else if (ena) begin
            // Implementation Step 3: Enable Logic
            // Implement the synchronous enable logic for the shift operation
            // Implementation Step 4: Shift Register Logic
            // Implement the shift register logic to shift the q register right by one bit
            q <= {1'b0, q[3:1]}; // Shift q right by one bit
        end
    end
end

// Implementation Step 5: Priority Logic
// This is already handled in the load and enable logic above

// Implementation Step 6: Output Logic
// Assign the contents of the q register to the output port q
assign q = q; // Output the contents of the q register

endmodule