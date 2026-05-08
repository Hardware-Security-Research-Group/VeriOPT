// Step 1: Define the module and its ports
module TopModule(
    input clk, 
    input reset, 
    output reg [31:0] q
);

// Step 2: Define the internal signals and registers
reg [31:0] lfsr;
reg [31:0] next_lfsr;

// Step 3: Implement the reset logic
// Reset the output q to 32'h1 when the reset signal is active high
always @(posedge clk) begin
    if (reset) begin
        // Step 3: Reset the LFSR to 32'h1
        lfsr <= 32'h1;
    end else begin
        // Step 4: Implement the LFSR logic
        lfsr <= next_lfsr;
    end
end

// Step 4: Implement the LFSR logic
// Use XOR gates to produce the next state of the shift register
always @(*) begin
    // Step 4a: Calculate the XOR of the tap bits with the LSB output bit (q[0])
    reg [31:0] tap_xor;
    tap_xor[0] = lfsr[0];
    tap_xor[1] = lfsr[1] ^ lfsr[0];
    tap_xor[2] = lfsr[2] ^ lfsr[0];
    tap_xor[22] = lfsr[22] ^ lfsr[0];
    tap_xor[31] = lfsr[31] ^ lfsr[0];
    
    // Step 4b: Shift the bits to the right
    next_lfsr[31:1] = lfsr[30:0];
    next_lfsr[0] = tap_xor[31];
    
    // Step 4c: Assign the remaining bits
    for (int i = 3; i < 22; i++) begin
        next_lfsr[i] = lfsr[i-1];
    end
    for (int i = 23; i < 31; i++) begin
        next_lfsr[i] = lfsr[i-1];
    end
end

// Step 5: Assign the output
// Assign the output q to the current state of the LFSR
assign q = lfsr;

endmodule