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
        if (q == 7) begin
            // Fix: Wrap around to 0 when q reaches 7
            q <= 0;
        end else begin
            // Fix: Increment q by 1 when a is low
            q <= q + 1;
        end
    end
end

endmodule