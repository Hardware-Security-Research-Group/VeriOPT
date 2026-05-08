module TopModule (
    input clk,     // Input clock signal
    input in,      // Input signal to the XOR gate
    output reg out // Output from the D Flip-Flop
);

    // Step 2: XOR Gate Implementation
    // Declare a wire to hold the output of the XOR gate
    wire xor_out;

    // Implement the XOR operation
    assign xor_out = in ^ out;

    // Step 3: D Flip-Flop Implementation
    // Sequential block triggered on the positive edge of the clock
    always @(posedge clk) begin
        // Assign the output of the XOR gate to the D Flip-Flop
        out <= xor_out;
    end

    // Fix: Initialize out to 0 to avoid undefined initial state
    initial begin
        out = 0;
    end

endmodule