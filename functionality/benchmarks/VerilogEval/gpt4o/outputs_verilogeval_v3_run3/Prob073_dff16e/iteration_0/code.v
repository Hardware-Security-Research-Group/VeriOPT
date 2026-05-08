module TopModule (
    input wire clk,             // Clock signal
    input wire resetn,          // Synchronous active-low reset signal
    input wire [1:0] byteena,   // 2-bit byte-enable input
    input wire [15:0] d,        // 16-bit input data
    output reg [15:0] q         // 16-bit output representing the state of the flip-flops
);

    // Step 1: Module Declaration with Input and Output Ports
    // - Inputs: clk, resetn, byteena, d
    // - Outputs: q

    // Step 2: Register Declaration
    // - Declare a 16-bit register q to store the output of the flip-flops

    // Step 3: Always Block for Flip-Flops
    // - Sensitive to the positive edge of clk

    always @(posedge clk) begin
        // Step 4: Synchronous Reset Logic
        // - If resetn is low, reset q to 0
        if (!resetn) begin
            q <= 16'b0;
        end else begin
            // Step 5: Byte-Enable Logic
            // - Update upper byte q[15:8] if byteena[1] is high
            if (byteena[1]) begin
                q[15:8] <= d[15:8];
            end

            // - Update lower byte q[7:0] if byteena[0] is high
            if (byteena[0]) begin
                q[7:0] <= d[7:0];
            end
        end
    end

    // Step 6: Sequential Logic Implementation
    // - Ensures changes are only applied on the positive edge of clk
    // - Byte-enable logic correctly influences the state of q

    // Step 7: Output Assignment
    // - The updated register q is directly used as the output of the module

endmodule