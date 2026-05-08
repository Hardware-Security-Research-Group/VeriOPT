// Step 1: Define the module interface
module TopModule(
    // Input ports
    input  clk, 
    input  reset,
    // Output port
    output [31:0] q
);

// Step 2: Initialize the output signal q
reg [31:0] q;

// Step 3: Define the Galois LFSR
// Define the tap positions: 32, 22, 2, and 1
wire tap_32;
wire tap_22;
wire tap_2;
wire tap_1;

// Step 4: Implement the sequential logic
always @(posedge clk or posedge reset) begin
    // Step 4a: Reset the output signal q to 32'h1 when the reset signal is active high
    if (reset) begin
        q <= 32'h1;
    end else begin
        // Step 4b: Calculate the next state of the shift register
        // XOR gates to produce the next state at the tap positions
        tap_32 <= q[0] ^ q[31];
        tap_22 <= q[0] ^ q[21];
        tap_2 <= q[0] ^ q[1];
        tap_1 <= q[0];
        
        // Shift the bits to the right at the non-tap positions
        q[31] <= tap_32;
        q[30:22] <= q[29:21];
        q[21] <= tap_22;
        q[20:2] <= q[19:1];
        q[1] <= tap_2;
        q[0] <= tap_1;
    end
end

endmodule