module TopModule(
    input  clk,
    input  resetn,
    input  [1:0] byteena,
    input  [15:0] d,
    output [15:0] q
);

// Step 1: Define the Module and Parameters
// Define the module name as TopModule with the specified input and output ports.
// Define the parameters for the module, including the width of the input data d and the output q.

// Step 2: Declare the Internal Registers
// Declare 16 internal D flip-flops to store the data.
reg [15:0] q;

// Step 3: Implement the Reset Logic
// Implement the synchronous reset logic to reset all 16 D flip-flops when resetn is low.
always @(posedge clk) begin
    // Step 3: Implement the Reset Logic
    if (!resetn) begin
        // Reset all 16 D flip-flops when resetn is low.
        q <= 16'd0;
    end else begin
        // Step 4: Implement the Byte-Enable Logic
        // Implement the byte-enable logic to control whether each byte of the 16 registers should be written to on that cycle.
        if (byteena[1]) begin
            // Write to the upper byte if byteena[1] is high.
            q[15:8] <= d[15:8];
        end else begin
            // Retain the previous value of the upper byte if byteena[1] is low.
            q[15:8] <= q[15:8];
        end
        if (byteena[0]) begin
            // Write to the lower byte if byteena[0] is high.
            q[7:0] <= d[7:0];
        end else begin
            // Retain the previous value of the lower byte if byteena[0] is low.
            q[7:0] <= q[7:0];
        end
    end
end

// Step 5: Implement the D Flip-Flop Logic
// The D flip-flop logic is implemented in the always block above.
// This step is implicitly implemented and does not require additional code.

// Step 6: Implement the Output Logic
// Implement the output logic to assign the values of the internal registers to the output q.
// Since q is already assigned the correct value in the always block, no additional code is required.

// Step 7: Combine the Logic
// The logic is combined in the always block above.
// This step is implicitly implemented and does not require additional code.

endmodule