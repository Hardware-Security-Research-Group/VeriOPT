module TopModule(
    input clk,
    input a,
    output reg [2:0] q
);

// Step 2: Declare Registers
// Initialize q to undefined (x) for matching the initial waveform state
initial q = 3'bx; // q will be initially undefined (x)

// Step 3: Implement Sequential Logic
always @(posedge clk) begin
    if (a) begin
        // If 'a' is 1, set q to 4
        q <= 3'b100;
    end else begin
        // If 'a' is 0, increment q
        q <= q + 1;
        // Roll over q to 0 if it reaches 6
        if (q == 3'b110) begin
            q <= 3'b000;
        end
    end
end

endmodule