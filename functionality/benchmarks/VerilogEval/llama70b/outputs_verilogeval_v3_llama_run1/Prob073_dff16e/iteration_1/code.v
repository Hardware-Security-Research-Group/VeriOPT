// Step 1: Define the module interface
module TopModule(
    input clk, 
    input resetn, 
    input [1:0] byteena, 
    input [15:0] d, 
    output [15:0] q
);

// Step 2: Declare the internal registers
reg [15:0] internal_registers;

// Step 3: Implement the synchronous reset logic
// Use the resetn signal to reset the internal registers on the positive edge of clk
// Fix 1: Make the reset logic synchronous with the clock signal
always @(posedge clk) begin
    // Implementation step 3: Reset the internal registers when resetn is low
    if (!resetn) begin
        // Fix 2: Reset the internal registers to 0 when resetn is low
        internal_registers <= 16'd0;
    end else begin
        // Fix 3: Review the implementation of the TopModule and compare it with the RefModule
        // to identify the cause of the mismatch
        // Fix 4: Check if both byteena[1] and byteena[0] are high
        if (byteena[1] && byteena[0]) begin
            // Implementation step 4a: Write to both upper and lower bytes when both byteena[1] and byteena[0] are high
            internal_registers <= d;
        end else if (byteena[1]) begin
            // Implementation step 4b: Write to the upper byte (d[15:8]) when byteena is high
            internal_registers[15:8] <= d[15:8];
            // Fix 5: Do not modify the lower byte when byteena[0] is low
            internal_registers[7:0] <= internal_registers[7:0];
        end else if (byteena[0]) begin
            // Implementation step 4c: Write to the lower byte (d[7:0]) when byteena[0] is high
            internal_registers[7:0] <= d[7:0];
            // Fix 6: Do not modify the upper byte when byteena[1] is low
            internal_registers[15:8] <= internal_registers[15:8];
        end else begin
            // Fix 7: Do not modify the internal registers when both byteena[1] and byteena[0] are low
            internal_registers <= internal_registers;
        end
    end
end

// Step 5: Assign the output q to the internal registers
// Fix 8: Explicitly show the fixes inside the code with comments
assign q = internal_registers; // Fix 8: Assign the output q to the internal registers

endmodule