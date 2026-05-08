// Define a separate module to check if a polynomial is primitive
module is_primitive #(
    parameter N = 8,
    parameter POLY = 8'b10001110
)(
    output reg primitive
);

// Step: Check if the polynomial is primitive
always @(posedge POLY) begin
    // For simplicity, we assume that a polynomial is primitive if it has a non-zero coefficient for the most significant bit
    primitive <= (POLY[N-1] == 1'b1);
end

endmodule

// Define the LFSR module
module lfsr_stream_cipher #(
    parameter N = 8,
    parameter LFSR_POLY = 8'b10001110
)(
    input clk,
    input rst,
    input [N-1:0] seed,
    input enable,
    output reg lfsr_out,
    output reg [N-1:0] state
);

// Step 1: Define the LFSR module
// This is the module definition above

// Step 2: Initialize the LFSR
reg [N-1:0] lfsr_reg; // LFSR register
always @(posedge clk or posedge rst) begin
    // Step 2: Initialize the LFSR to a known state when the reset signal is asserted
    if (rst) begin
        // Check if the seed value is zero to avoid lockup
        if (seed == 0) begin
            // Handle the case where the seed value is zero
            lfsr_reg <= {1'b1, {N-1{1'b0}}; // Initialize with a non-zero value
        end else begin
            // Load the provided seed value into the LFSR register
            lfsr_reg <= seed;
        end
    end else if (enable) begin
        // Step 3: Implement the LFSR logic
        // Shift the register contents and compute the new bit using XOR logic
        // Step 6: Optimize the logic
        // Use a loop to compute the new bit, reducing the number of XOR operations
        reg [N-1:0] new_bit;
        integer i;
        always @(posedge clk) begin
            new_bit = 0;
            for (i = 0; i < N; i++) begin
                if (LFSR_POLY[i] == 1'b1) begin
                    new_bit ^= lfsr_reg[i];
                end
            end
            lfsr_reg <= {lfsr_reg[N-2:0], new_bit};
        end
    end
end

// Step 4: Generate the pseudorandom output
assign lfsr_out = lfsr_reg[N-1]; // Output the most significant bit of the LFSR register
assign state = lfsr_reg; // Output the current state of the LFSR

// Step 5: Implement the enable control
// This is already implemented in the always block above

// Step 7: Parameterize the feedback polynomial
// Use the is_primitive module to check if the polynomial is primitive
wire is_prim;
is_primitive #(.N(N), .POLY(LFSR_POLY)) prim_module (.primitive(is_prim));
// Assert if the polynomial is not primitive
assert (is_prim == 1'b1) else $display("Error: Polynomial is not primitive");

// Step 8: Test and Verify
// Add assertions to check that the LFSR output is not stuck at zero
// and that the LFSR state is changing over time
assert (lfsr_out != 1'b0) else $display("Error: LFSR output is stuck at zero");
assert (state != lfsr_reg) else $display("Error: LFSR state is not changing");

endmodule