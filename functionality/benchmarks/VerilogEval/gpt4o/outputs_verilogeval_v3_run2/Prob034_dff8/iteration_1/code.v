module TopModule (
    input wire clk,            // Step 1: Declare input port 'clk'
    input wire [7:0] d,        // Step 1: Declare 8-bit input port 'd'
    output reg [7:0] q         // Step 1: Declare 8-bit output port 'q'
);

// Fix: Initialize q to zero to ensure it starts in a known state
initial begin
    q = 8'b0;                  // Initialize q to all zeros
end

// Step 3: Always block for D Flip-Flops
always @(posedge clk) begin
    q <= d;                    // On positive edge of clk, latch input 'd' to output 'q'
end

// Step 4: 'q' is already connected to the output through the output declaration

endmodule