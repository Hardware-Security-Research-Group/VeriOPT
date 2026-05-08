module TopModule (
    input  clk,
    input  reset,
    input  [31:0] in,
    output [31:0] out
);

// Step 1: Declare the module and its ports
// (Already done above)

// Step 2: Initialize the output register
reg [31:0] out_reg; // Output register to store the output value
reg [31:0] prev_in; // Register to store the previous value of the input signal

// Initialize the output register and previous input register
initial begin
    out_reg = 32'd0; // Initialize out_reg to 0
    prev_in = 32'd0; // Initialize prev_in to 0
end

// Step 3: Detect the falling edge of the input signal
always @(posedge clk) begin
    // Step 4: Update the output register
    if (reset) begin // If reset is active high
        // Fix 1: Reset out_reg to 0 when reset is active
        out_reg <= 32'd0; 
        // Fix 2: Update prev_in with the current value of in when reset is active
        prev_in <= in; 
    end else begin
        // Store the previous value of in
        reg [31:0] temp_prev_in; // Temporary register to store the previous value of in
        temp_prev_in = prev_in; // Store the previous value of in in temp_prev_in
        prev_in <= in; // Update prev_in with the current value of in
        // Iterate over each bit of the input signal
        for (int i = 0; i < 32; i++) begin
            // Fix 3: Set the corresponding bit in out_reg to 1 when a falling edge is detected
            if (~in[i] && temp_prev_in[i]) begin 
                // Set the corresponding bit in out_reg to 1
                out_reg[i] <= 1'b1; 
            // Fix 4: Reset the corresponding bit in out_reg to 0 when a rising edge is detected
            end else if (in[i] && ~temp_prev_in[i]) begin 
                // Reset the corresponding bit in out_reg to 0
                out_reg[i] <= 1'b0; 
            // Fix 5: No change in the input signal, keep the previous value
            end else if (in[i] == temp_prev_in[i]) begin
                // Keep the previous value of out_reg
                out_reg[i] <= out_reg[i];
            end
        end
        // Fix 6: Update prev_in with the current value of in
        prev_in <= in;
    end
end

// Step 5: Assign the output
assign out = out_reg; // Assign the value of out_reg to the output port out

endmodule