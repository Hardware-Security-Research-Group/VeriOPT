module TopModule (
    input clk,      // Input clock signal
    input in,       // Input signal
    output out      // Output signal
);

    // Step 2: Declare internal wire and register
    wire xor_out;   // Wire to hold the output of the XOR operation
    reg dff_out;    // Register to hold the output of the D flip-flop

    // Fix: Initialize the D flip-flop to a known state
    initial begin
        dff_out = 0; // Initialize dff_out to 0 to ensure a known starting state
    end

    // Step 3: Implement the XOR operation
    // XOR operation between 'in' and the output of the D flip-flop 'dff_out'
    assign xor_out = in ^ dff_out;

    // Step 4: Implement the D Flip-Flop
    // D flip-flop is triggered on the positive edge of the clock.
    // It takes 'xor_out' as input and updates 'dff_out'.
    always @(posedge clk) begin
        dff_out <= xor_out;
    end

    // Step 5: Assign the register 'dff_out' to the output 'out'
    assign out = dff_out;

endmodule