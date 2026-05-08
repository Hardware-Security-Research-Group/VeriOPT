// Step 1: Module Declaration
module TopModule(
    input  clk,
    input  resetn,
    input  [1:0] byteena,
    input  [15:0] d,
    output [15:0] q
);

// Step 2: Internal Signals and Registers
reg [7:0] upper_byte; // Upper byte register
reg [7:0] lower_byte; // Lower byte register

// Step 3: Byte Enable Logic
// Implementing the logic to control the writing of each byte based on byteena
always @(posedge clk) begin
    // Step 6: Reset Logic
    if (!resetn) begin // Synchronous reset
        upper_byte <= 8'd0; // Reset upper byte
        lower_byte <= 8'd0; // Reset lower byte
    end else begin
        // Check byteena bits to determine which bytes to update
        if (byteena[1]) begin // Update upper byte if byteena[1] is high
            upper_byte <= d[15:8]; // Update upper byte with new data
        end
        if (byteena[0]) begin // Update lower byte if byteena[0] is high
            lower_byte <= d[7:0]; // Update lower byte with new data
        end
    end
end

// Step 4: D Flip-Flop Instantiation
// Implicitly done in the always block above, where we update the registers on the positive edge of clk

// Step 5: Output Assignment
// Assigning output q based on the internal registers
assign q = {upper_byte, lower_byte}; // Combine upper and lower bytes to form the 16-bit output

endmodule