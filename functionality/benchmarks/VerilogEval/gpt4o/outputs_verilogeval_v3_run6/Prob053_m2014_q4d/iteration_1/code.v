module TopModule (
    input  wire clk,     // Input clock
    input  wire in,      // Input signal
    output wire out      // Output signal
);

    // Register to store the output of the D flip-flop
    // Fix: Initialize 'q' to a known state to prevent undefined behavior at the first clock edge
    reg q = 0;  

    // Wire to store the result of the XOR operation
    wire xor_out;

    // Step 2: Instantiate XOR Logic
    // XOR gate takes 'in' and 'q' and produces 'xor_out'
    assign xor_out = in ^ q;

    // Step 3: Implement the D Flip-Flop
    // Positive edge triggered D flip-flop
    always @(posedge clk) begin
        // Assign the XOR output to the flip-flop register 'q'
        q <= xor_out;
    end

    // Step 4: Assign the Flip-Flop Output
    // Connect the flip-flop output 'q' to the module output 'out'
    assign out = q;

endmodule