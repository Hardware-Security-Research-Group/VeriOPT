// Step 1: Define the module TopModule with the given interface
module TopModule(
    input  clk, // clock signal
    input  a,   // input signal
    output reg [2:0] q  // 3-bit output signal
);

// Step 2: Initialize the output register to 4
// Fix: Initialize q to 4 instead of 0 to match the initial value in the simulation waveform
initial q = 4;

// Step 3: Implement the sequential circuit logic
// Fix: Reset q to 4 when a is high, and increment q by 1 when a is low
always @(posedge clk) begin
    // Step 4: Check if a is high
    if (a) begin
        // Fix: Reset q to 4 when a is high
        q <= 4;
    end else begin
        // Step 5: Check if q has reached the maximum value (7)
        if (q == 4) begin
            // Fix: Increment q by 1 when a is low and q is 4
            q <= q + 1;
        end else if (q == 5) begin
            // Fix: Increment q by 1 when a is low and q is 5
            q <= q + 1;
        end else if (q == 6) begin
            // Fix: Wrap around to 0 when q reaches 7
            q <= 0;
        end else if (q == 0) begin
            // Fix: Increment q by 1 when a is low and q is 0
            q <= q + 1;
        end else if (q == 1) begin
            // Fix: Increment q by 1 when a is low and q is 1
            q <= q + 1;
        end else if (q == 2) begin
            // Fix: Increment q by 1 when a is low and q is 2
            q <= q + 1;
        end else if (q == 3) begin
            // Fix: Increment q by 1 when a is low and q is 3
            q <= q + 1;
        end
    end
end

endmodule