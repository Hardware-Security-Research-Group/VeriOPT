module TopModule (
    input [99:0] a,       // Step 1: Define a 100-bit input signal 'a'
    input [99:0] b,       // Step 1: Define a 100-bit input signal 'b'
    input sel,            // Step 1: Define a 1-bit select signal 'sel'
    output reg [99:0] out // Step 1: Define a 100-bit output signal 'out'
);

    // Step 2: Implement the multiplexer logic
    always @(*) begin
        if (sel == 1'b0) begin
            out = a; // If 'sel' is 0, assign 'a' to 'out'
        end else begin
            out = b; // If 'sel' is 1, assign 'b' to 'out'
        end
    end

endmodule