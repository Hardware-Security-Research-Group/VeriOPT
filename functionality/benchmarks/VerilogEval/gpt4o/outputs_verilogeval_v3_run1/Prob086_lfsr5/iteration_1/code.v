module TopModule (
    input clk,
    input reset,
    output reg [4:0] q  // Output is a 5-bit register
);

    // Declare a 5-bit register to hold the current state of the LFSR
    reg [4:0] lfsr;

    // Change feedback from wire to reg to use inside always block
    reg feedback;  // Fixed: Declare feedback as reg

    // Always block triggered on the positive edge of the clock
    always @(posedge clk) begin
        // Implementation step 3: Synchronous reset
        if (reset) begin
            // Set the LFSR to the initial state on reset
            lfsr <= 5'b00001;
        end else begin
            // Implementation step 4: Feedback logic
            // Compute the feedback as the XOR of the LSB and the tap positions
            feedback = lfsr[0] ^ lfsr[2];  // Fixed: Use reg feedback inside always

            // Implementation step 5: Shift register logic
            // Shift right and insert feedback into the MSB
            lfsr <= {feedback, lfsr[4:1]};
        end
    end

    // Implementation step 6: Output assignment
    // Assign the current state of the LFSR to the output
    always @(*) begin
        q = lfsr;
    end

endmodule