module TopModule (
    input clk,            // Clock signal
    input resetn,         // Synchronous, active-low reset
    input [1:0] byteena,  // 2-bit byte-enable input
    input [15:0] d,       // 16-bit input data
    output reg [15:0] q   // 16-bit output data
);

    // Step 3: Always block for Flip-Flops
    always @(posedge clk) begin
        // Substep 3a: Synchronous Reset
        if (!resetn) begin
            q <= 16'b0; // Reset all bits of q to 0
        end else begin
            // Substep 3b: Byte-Enable Logic
            if (byteena[1]) begin
                q[15:8] <= d[15:8]; // Update the upper byte of q
            end
            if (byteena[0]) begin
                q[7:0] <= d[7:0]; // Update the lower byte of q
            end
        end
    end

    // Step 4: Output Assignment
    // The output is directly connected to the register q
    // This is inherently done since q is declared as output reg

endmodule