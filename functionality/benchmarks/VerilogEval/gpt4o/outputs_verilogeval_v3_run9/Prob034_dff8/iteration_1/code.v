module TopModule(
    input clk,           // Step 1: Input clock signal
    input reset,         // Fix: Add reset signal to module interface
    input [7:0] d,       // Step 1: 8-bit data input
    output reg [7:0] q   // Step 1: 8-bit data output
);

    // Step 2: Declare internal register to hold the D flip-flops' outputs
    reg [7:0] internal_q;

    // Step 3: Implementing the D flip-flops with reset
    always @(posedge clk or negedge reset) begin
        // Fix: Implementing reset logic
        if (!reset) begin
            internal_q <= 8'b0;  // Initialize to zero on reset
        end else begin
            // Step 3a: On positive edge of clk, latch the input 'd' into internal register
            internal_q <= d;
        end
    end

    // Step 4: Assign the value of internal register to the output 'q'
    assign q = internal_q;

endmodule