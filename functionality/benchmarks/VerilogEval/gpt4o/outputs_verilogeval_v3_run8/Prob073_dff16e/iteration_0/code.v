module TopModule (
    input clk,         // Clock signal
    input resetn,      // Synchronous, active-low reset
    input [1:0] byteena, // 2-bit byte-enable control
    input [15:0] d,    // 16-bit input data
    output reg [15:0] q // 16-bit output data
);

// Step 2: Register Declaration
reg [7:0] dff_upper; // 8-bit register for upper byte
reg [7:0] dff_lower; // 8-bit register for lower byte

// Step 3: Synchronous Logic for D Flip-Flops
always @(posedge clk) begin
    // Substep 3.1: Synchronous Reset Logic
    if (!resetn) begin
        dff_upper <= 8'b0; // Reset upper byte to 0
        dff_lower <= 8'b0; // Reset lower byte to 0
    end else begin
        // Substep 3.2: Byte-Enable Logic
        if (byteena[1]) begin
            dff_upper <= d[15:8]; // Update upper byte if byteena[1] is high
        end
        if (byteena[0]) begin
            dff_lower <= d[7:0]; // Update lower byte if byteena[0] is high
        end
    end
end

// Step 4: Output Assignment
always @(*) begin
    q = {dff_upper, dff_lower}; // Assign concatenated upper and lower bytes to output
end

endmodule