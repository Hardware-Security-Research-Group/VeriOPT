module TopModule(
    input clk,    // Step 2: Define input for clock signal
    input d,      // Step 2: Define input for data signal
    output reg q  // Step 2: Define output as a register for storing the flip-flop state
);

    // Step 3: Implement the D Flip-Flop Logic
    always @(posedge clk) begin
        q <= d;  // On the rising edge of the clock, assign the input 'd' to the output 'q'
    end

endmodule