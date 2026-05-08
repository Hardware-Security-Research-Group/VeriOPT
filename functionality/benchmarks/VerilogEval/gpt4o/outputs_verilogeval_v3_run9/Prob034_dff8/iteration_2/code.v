module TopModule(
    input clk,           // Step 1: Input clock signal
    input [7:0] d,       // Step 1: 8-bit data input
    output reg [7:0] q   // Step 1: 8-bit data output
);

    // Step 2: Declare internal register to hold the D flip-flops' outputs
    reg [7:0] internal_q;

    // Fix: Using initial block to initialize the internal register
    initial begin
        internal_q = 8'b0;  // Initialize to zero
    end

    // Step 3: Implementing the D flip-flops
    always @(posedge clk) begin
        // Step 3a: On positive edge of clk, latch the input 'd' into internal register
        internal_q <= d;
    end

    // Step 4: Assign the value of internal register to the output 'q'
    assign q = internal_q;

endmodule