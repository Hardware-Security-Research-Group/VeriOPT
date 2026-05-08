module TopModule(
    input  clk,
    input  areset,
    input  x,
    output reg z
);

// Step 1: State Machine Design
// Define the states of the Moore state machine
reg state; // 0: Initial state, 1: State where we have received the first '1' bit

// Step 2: Input Accumulation and Bit Inversion
// Design a register to accumulate the input bits
reg [31:0] accumulated_bits; // Assuming a 32-bit width for simplicity

// Step 3: Output Generation
// Based on the current state and the accumulated input bits, generate the output 'z'
always @(posedge clk or negedge areset) begin
    if (!areset) begin // Reset Logic (Step 4)
        // Reset the state machine and clear the registers
        state <= 0;
        accumulated_bits <= 0;
        z <= 0;
    end else begin
        // Input Accumulation and Bit Inversion (Step 2)
        if (state == 0) begin
            // Accumulate the input bits in the initial state
            if (x == 1) begin
                state <= 1;
                accumulated_bits <= 1;
            end else begin
                accumulated_bits <= {accumulated_bits[30:0], 0};
            end
        end else begin
            // Invert the bits after the first '1' is encountered
            accumulated_bits <= {accumulated_bits[30:0], ~x};
        end

        // Output Generation (Step 3)
        // Generate the output 'z' based on the current state and the accumulated input bits
        if (state == 1) begin
            z <= accumulated_bits[0]; // Output the least significant bit
        end else begin
            z <= 0; // Output 0 in the initial state
        end
    end
end

// Step 5: Clock-Triggered Logic
// Ensure that all sequential logic is triggered on the positive edge of the clock 'clk'
// This is already implemented in the always block above

endmodule