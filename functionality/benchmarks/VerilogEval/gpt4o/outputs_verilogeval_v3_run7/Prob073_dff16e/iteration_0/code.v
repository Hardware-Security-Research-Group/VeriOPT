module TopModule (
    input clk,
    input resetn,
    input [1:0] byteena,
    input [15:0] d,
    output reg [15:0] q
);

// Step 1: Module Declaration
// Declaring the module with input and output ports as specified

// Step 2: Register Declarations
// `q` is declared as a 16-bit register to store the output values

// Step 3: Always Block for D Flip-Flops
// Implementing an always block triggered on the positive edge of clk
always @(posedge clk) begin
    // Step 4: Reset Logic
    // Implement synchronous reset logic
    if (!resetn) begin
        q <= 16'b0; // If reset is active, set q to 0
    end else begin
        // Step 5: Byte-Enable Logic
        // Check and update the upper byte if byteena[1] is high
        if (byteena[1]) begin
            q[15:8] <= d[15:8];
        end
        // Check and update the lower byte if byteena[0] is high
        if (byteena[0]) begin
            q[7:0] <= d[7:0];
        end
    end
end

// Step 6: Output Assignment
// The register q naturally serves as the output

endmodule