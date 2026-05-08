module TopModule(
    input clk,
    input reset,
    input [31:0] in,
    output [31:0] out
);

// Step 1: Declare the module and its ports (already done)

// Step 2: Initialize the output register
reg [31:0] out_reg; // Declare a 32-bit register to store the output value
reg [31:0] in_prev; // Declare a 32-bit register to store the previous value of the input signal
always @(posedge clk or posedge reset) begin
    // Step 6: Handle the reset condition
    if (reset) begin
        out_reg <= 32'd0; // Initialize out_reg to 0 on reset
        in_prev <= 32'd0; // Initialize in_prev to 0 on reset
    end else begin
        // We will update out_reg later in the code
    end
end

// Step 3: Detect the falling edge of the input signal
always @(posedge clk) begin
    if (!reset) begin
        in_prev <= in; // Update in_prev with the current value of in
    end else begin
        // Fix: Reset in_prev to 0 on reset
        in_prev <= 32'd0; // Reset in_prev to 0 on reset
    end
end

// Step 4: Set the output register on falling edge detection
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Fix: Reset out_reg to 0 on reset
        out_reg <= 32'd0;
    end else begin
        for (int i = 0; i < 32; i++) begin
            // Compare the current value of in with in_prev to detect the falling edge
            if (in_prev[i] == 1'b1 && in[i] == 1'b0) begin
                // Fix: Set the corresponding bit in out_reg to 1 only when reset is low
                out_reg[i] <= 1'b1; // Set the corresponding bit in out_reg to 1
            end else if (in_prev[i] == 1'b1 && in[i] == 1'b1) begin
                // Fix: Keep the corresponding bit in out_reg as it is when the input is still high
                out_reg[i] <= out_reg[i];
            end else begin
                // Fix: Reset the corresponding bit in out_reg to 0 when the input is low and was low in the previous cycle
                out_reg[i] <= 1'b0;
            end
        end
    end
end

// Step 5: Assign the output port
assign out = out_reg; // Assign the output port out to the value of out_reg

endmodule