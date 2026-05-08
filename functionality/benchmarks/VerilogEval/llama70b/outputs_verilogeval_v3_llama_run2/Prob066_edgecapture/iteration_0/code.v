// Step 1: Declare the module TopModule with the given interface
module TopModule(
    input clk, 
    input reset, 
    input [31:0] in, 
    output reg [31:0] out
);

// Step 2: Initialize the output register
reg [31:0] out_reg; // Initialize the output register to all zeros
initial out_reg = 32'd0; // Initialize the output register to all zeros

// Step 3: Detect the transition from 1 to 0 in the input signal
reg [31:0] prev_in; // Declare a 32-bit register to store the previous value of the input signal
always @(posedge clk) begin
    // Step 3b: Compare the current input value with the previous input value
    // Step 3c: Check for a transition from 1 to 0 in each bit position
    prev_in <= in;
end

// Step 4: Update the output register
always @(posedge clk) begin
    // Step 4a: If a transition from 1 to 0 is detected in any bit position, set the corresponding output bit to 1
    // Step 4b: Otherwise, keep the output bit unchanged
    if (~reset) begin
        out_reg <= 32'd0; // Reset the output register to all zeros
    end else begin
        for (int i = 0; i < 32; i++) begin
            if (prev_in[i] == 1'b1 && in[i] == 1'b0) begin
                out_reg[i] <= 1'b1; // Set the corresponding output bit to 1
            end else begin
                out_reg[i] <= out_reg[i]; // Keep the output bit unchanged
            end
        end
    end
end

// Step 5: Reset the output register
always @(posedge clk) begin
    // Step 5a: If the reset signal reset is active high, reset the output register out_reg to all zeros
    if (reset) begin
        out_reg <= 32'd0; // Reset the output register to all zeros
    end
end

// Step 6: Assign the output register to the output port
assign out = out_reg; // Assign the output register to the output port out

endmodule