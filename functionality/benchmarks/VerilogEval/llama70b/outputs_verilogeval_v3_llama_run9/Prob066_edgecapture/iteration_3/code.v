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
// Fix: Initialize out_reg to keep track of captured bits

always @(posedge clk) begin
    // Implementation Step 5: Implement the reset logic
    if (reset) begin
        // Reset the output register and previous input register
        out_reg <= 32'd0; // Fix: Reset out_reg when reset is active high
        prev_in <= 32'd0;
    end else begin
        // Implementation Step 4: Implement the capture logic
        for (int i = 0; i < 32; i++) begin
            // Fix: Set the bit to 1 when input bit changes from 1 to 0
            if (prev_in[i] == 1'b1 && in[i] == 1'b0) begin
                out_reg[i] <= 1'b1; // Fix: Set the bit to 1
            end else if (out_reg[i] == 1'b1) begin
                // Fix: Keep the bit set to 1 once it has been captured
                out_reg[i] <= 1'b1;
            end else begin
                // Fix: Reset the bit to 0 if it has not been captured
                out_reg[i] <= 1'b0;
            end
        end
        // Update the previous input register
        prev_in <= in;
    end
end

// Implementation Step 6: Assign the output
always @(*) begin
    out = out_reg; // Fix: Assign out_reg to out
end

endmodule