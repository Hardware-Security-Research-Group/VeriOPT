module TopModule (
    input  wire clk,  // Clock input
    input  wire in,   // Input signal
    output reg  out   // Output signal, also used as input to the XOR gate
);

// Step 2: Internal Signal Declaration
wire xor_out;  // Internal wire to hold XOR result

// Step 3: XOR Gate Implementation
// Assign xor_out as the result of XOR operation between input 'in' and the flip-flop output 'out'
assign xor_out = in ^ out;

// Step 4: D Flip-Flop Implementation
// Positive edge-triggered D flip-flop
always @(posedge clk) begin
    out <= xor_out;  // Store the result of XOR into 'out' on positive edge of clock
end

// Fix: Initial condition to avoid undefined state in simulation
// Initializing 'out' to a known value, such as 0
initial begin
    out = 0;  // Initialize 'out' to 0 to ensure predictable simulation behavior
end

endmodule