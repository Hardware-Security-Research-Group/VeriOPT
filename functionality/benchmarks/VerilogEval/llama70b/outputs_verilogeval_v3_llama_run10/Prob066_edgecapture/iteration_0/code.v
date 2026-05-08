module TopModule(
    input clk,
    input reset,
    input [31:0] in,
    output reg [31:0] out
);

// Step 1: Declare the module and its ports
// (Already done in the module declaration)

// Step 2: Initialize the output register
reg [31:0] out_reg; // Declare a 32-bit register to store the output value
reg [31:0] prev_in; // Declare a 32-bit register to store the previous value of the input signal

// Step 3: Detect the falling edge of the input signal
always @(posedge clk or posedge reset) begin
    if (reset) begin // Reset condition
        // Step 5: Reset the output register
        out_reg <= 32'd0; // Reset out_reg to 0
        prev_in <= 32'd0; // Reset prev_in to 0
    end else begin
        // Update prev_in with the current value of in
        prev_in <= in;
        
        // Compare the current value of in with the previous value stored in prev_in
        for (int i = 0; i < 32; i++) begin
            if (~in[i] && prev_in[i]) begin // Check for falling edge
                // Step 4: Set the output register on falling edge detection
                out_reg[i] <= 1'b1; // Set the corresponding bit in out_reg to 1
            end else if (reset) begin
                out_reg[i] <= 1'b0; // Reset the corresponding bit in out_reg to 0
            end
        end
    end
end

// Step 6: Assign the output
always @(*) begin
    out <= out_reg; // Assign the value of out_reg to the output port out
end

endmodule