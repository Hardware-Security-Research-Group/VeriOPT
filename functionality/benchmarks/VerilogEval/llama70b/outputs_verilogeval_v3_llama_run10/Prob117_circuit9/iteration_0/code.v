module TopModule(
    input  clk,
    input  a,
    output [2:0] q
);

// Step 1: Declare the module TopModule with the specified input and output ports
// (Already done above)

// Step 2: Declare a 3-bit reg q to store the counter value
reg [2:0] q_reg;

// Initialize q_reg to 4 (Step 3a and Step 4)
always @(posedge clk) begin
    // Step 3: Implement the counter logic using an always block that increments q when a is low and clk is high
    if (~a) begin
        // Step 3b: Increment q when a is low and clk is high
        if (q_reg == 3'd7) begin
            // Step 4b: If q has reached 7, set it to 0 (wrap-around)
            q_reg <= 3'd0;
        end else begin
            q_reg <= q_reg + 1'd1;
        end
    end else begin
        // Step 3a: Initialize q to 4 when a is high
        q_reg <= 3'd4;
    end
end

// Step 5: Assign the value of q_reg to the output port q
assign q = q_reg;

endmodule