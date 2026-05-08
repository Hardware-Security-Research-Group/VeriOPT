module TopModule (
    input clk,    // Input clock signal
    input in,     // Input signal
    output out    // Output signal
);

    // Step 1a: Declare internal wire for XOR output
    wire xor_out;

    // Step 1b: Declare internal register for D flip-flop output
    reg dff_out;

    // Step 2a: Instantiate the XOR gate
    assign xor_out = in ^ dff_out; // XOR operation using input 'in' and flip-flop output

    // Step 3a: Implement the D flip-flop with positive edge-triggered clock
    always @(posedge clk) begin
        // Step 3b: Assign XOR output to D flip-flop output
        dff_out <= xor_out;
    end

    // Step 4a: Connect D flip-flop output to module output
    assign out = dff_out;

endmodule