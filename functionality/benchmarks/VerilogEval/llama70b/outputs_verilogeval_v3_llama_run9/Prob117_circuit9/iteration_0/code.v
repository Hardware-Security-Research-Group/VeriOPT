module TopModule(
    input clk,
    input a,
    output [2:0] q
);

// Step 2: Define the internal registers
reg [2:0] internal_q;

// Step 1: Declare the module (already done above)

// Step 3: Implement the increment logic
always @(posedge clk) begin
    // Step 3: Implement the increment logic
    if (!a) begin
        // Increment the internal register by 1
        internal_q <= internal_q + 1;
        
        // Step 4: Implement the wrap-around logic
        if (internal_q == 7) begin
            // Wrap around to 0 when the internal register reaches 7
            internal_q <= 0;
        end
    end
end

// Step 5: Assign the output
assign q = internal_q;

// Step 6: Handle the reset condition
always @(negedge clk or posedge a) begin
    // Reset the internal register to 0 when the clock is 0 or the input 'a' is 1
    internal_q <= 0;
end

endmodule