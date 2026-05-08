module TopModule (
    input clk,               // Clock signal
    input resetn,            // Synchronous active-low reset
    input [1:0] byteena,     // Byte-enable signals
    input [15:0] d,          // 16-bit input data
    output [15:0] q          // 16-bit output
);

    // Step 2: Declare the 16-bit register to hold the DFF states
    reg [15:0] q_reg;

    // Step 3: Always block to manage the D flip-flops
    always @(posedge clk) begin
        // Step 3a: Check synchronous active-low reset
        if (!resetn) begin
            // Reset all flip-flops to 0
            q_reg <= 16'b0;
        end else begin
            // Step 3b: Update the DFFs based on byteena signals
            if (byteena[1])
                q_reg[15:8] <= d[15:8]; // Update upper byte if byteena[1] is high
            if (byteena[0])
                q_reg[7:0] <= d[7:0];   // Update lower byte if byteena[0] is high
        end
    end

    // Step 4: Continuously assign the register value to the output
    assign q = q_reg;

endmodule