// Step 1: Declare the module and its ports
// Declare the module name as TopModule
// Declare the input ports: clk, resetn, in
// Declare the output port: out
module TopModule(
    input clk,
    input resetn,
    input in,
    output out
);

// Step 2: Define the internal signals and variables
// Define a 4-bit register to store the shift register values
// Define a variable to store the current state of the shift register
reg [3:0] shift_register; // 4-bit register to store the shift register values

// Step 3: Implement the D flip-flops
// Implement four D flip-flops with positive edge triggered clocks
// Connect the input port 'in' to the first D flip-flop
// Connect the output of each D flip-flop to the next one, creating a shift register
always @(posedge clk) begin
    // Step 4: Implement the synchronous reset
    // Reset the shift register to zero when resetn is low
    if (!resetn) begin
        // Use the non-blocking assignment operator (<=) to assign values to the registers
        shift_register <= 4'd0;
    end else begin
        // Shift the bits to the right and add the new input bit
        // Use the if-else statement to implement the reset logic
        shift_register <= {shift_register[2:0], in};
    end
end

// Step 5: Implement the output logic
// Connect the output of the last D flip-flop to the 'out' port
// Use the assign statement to connect the output of the shift register to the 'out' port
assign out = shift_register[3];

// Step 6: Write the Verilog code
// Use the always block to describe the sequential logic
// The always block is used above to implement the D flip-flops and the synchronous reset
// Use the non-blocking assignment operator (<=) to assign values to the registers
// The non-blocking assignment operator is used above to assign values to the shift_register
// Use the if-else statement to implement the reset logic
// The if-else statement is used above to implement the synchronous reset

endmodule