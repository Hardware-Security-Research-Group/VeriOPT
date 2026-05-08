module TopModule (
    input clk,
    input a,
    output reg [2:0] q
);

// Step 2: Declare a 3-bit register `q` to store the output value.
// This register is already declared in the output port list.

// Step 3: Implement an always block sensitive to the positive edge of clk
always @(posedge clk) begin
    // Step 4: Check the value of `a`
    if (a) begin
        // Step 4a: If `a` is 1, set `q` to 4
        q <= 3'b100;
    end
    else begin
        // Step 4b: If `a` is 0, increment `q`
        if (q == 3'b110) begin
            // Step 5: Reset `q` to 0 after reaching 6
            q <= 3'b000;
        end
        else begin
            // Increment `q`
            q <= q + 1;
        end
    end
end

endmodule