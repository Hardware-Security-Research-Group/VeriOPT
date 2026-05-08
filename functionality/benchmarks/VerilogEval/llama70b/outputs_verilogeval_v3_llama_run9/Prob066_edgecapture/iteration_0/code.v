module TopModule(
    input clk,
    input reset,
    input [31:0] in,
    output reg [31:0] out
);

// Implementation Step 1: Declare the module and ports
// (already done in the module declaration above)

// Implementation Step 2: Initialize the output register
reg [31:0] out_reg; // Initialize a 32-bit output register
reg [31:0] prev_in; // Register to store the previous value of the input

// Implementation Step 3: Create a bit-wise comparator
// (done implicitly in the always block below)

// Implementation Step 4: Implement the capture logic
always @(posedge clk) begin
    // Implementation Step 5: Implement the reset logic
    if (reset) begin
        // Reset the output register and previous input register
        out_reg <= 32'd0;
        prev_in <= 32'd0;
    end else begin
        // Capture bits that change from 1 to 0
        for (int i = 0; i < 32; i++) begin
            if (prev_in[i] == 1'b1 && in[i] == 1'b0) begin
                // Set the corresponding bit in the output register to 1
                out_reg[i] <= 1'b1;
            end
        end
        // Update the previous input register
        prev_in <= in;
    end
end

// Implementation Step 6: Assign the output
always @(*) begin
    out = out_reg;
end

endmodule