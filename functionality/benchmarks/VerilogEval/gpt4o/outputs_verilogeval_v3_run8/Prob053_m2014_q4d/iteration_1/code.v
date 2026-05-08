module TopModule (
    input clk,    // Input clock signal
    input in,     // Input signal
    output out    // Output signal
);

    // Internal wire for XOR output
    wire xor_out;

    // Internal register for D flip-flop output
    // Fix: Initialize dff_out to 0 to prevent mismatch at startup
    reg dff_out = 0; 

    // Instantiate the XOR gate
    // XOR operation using input 'in' and flip-flop output
    assign xor_out = in ^ dff_out; 

    // Implement the D flip-flop with positive edge-triggered clock
    always @(posedge clk) begin
        // Assign XOR output to D flip-flop output
        dff_out <= xor_out; 
    end

    // Connect D flip-flop output to module output
    assign out = dff_out;

endmodule