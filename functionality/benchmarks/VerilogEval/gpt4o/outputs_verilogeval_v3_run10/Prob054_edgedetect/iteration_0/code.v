module TopModule (
    input clk,            // Step 1: Declare input clock signal
    input [7:0] in,       // Step 1: Declare 8-bit input vector
    output reg [7:0] pedge // Step 1: Declare 8-bit output vector for positive edge detection
);

    // Step 2: Declare register to store previous state of input vector
    reg [7:0] prev;

    // Step 3: Always block sensitive to positive edge of clock signal
    always @(posedge clk) begin
        // Step 4: Positive edge detection logic
        // Compare current input with previous input to detect 0 to 1 transitions
        pedge <= (in & ~prev);
        // Update prev to current input for next cycle's comparison
        prev <= in;
    end

endmodule