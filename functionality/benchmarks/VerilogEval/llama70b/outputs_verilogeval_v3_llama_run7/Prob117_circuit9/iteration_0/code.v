module TopModule(
    input  clk,
    input  a,
    output reg [2:0] q
);

// Step 1: Declare the module and its ports
// The module name is 'TopModule' with input ports 'clk' and 'a', and output port 'q' which is a 3-bit signal.

// Step 2: Initialize the counter
reg [2:0] count; // Initialize a 3-bit register to store the count value.
initial count = 3'b100; // The initial value of the counter should be 4 as per the waveform.

// Step 3: Implement the counting logic
always @(posedge clk) begin
    // When 'a' is 0 and 'clk' is high, increment the counter by 1.
    if (~a) begin
        // Use a conditional statement to reset the counter to 0 after reaching its maximum value (7).
        if (count == 3'b111) begin
            count <= 3'b000;
        end else begin
            count <= count + 1'b1;
        end
    end else begin
        // When 'a' is 1, do not increment the counter.
        // Keep the count value unchanged.
    end
end

// Step 4: Assign the output
assign q = count; // Assign the current count value to the output 'q'.

endmodule