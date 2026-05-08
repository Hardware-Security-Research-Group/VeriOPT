module TopModule(
    input clk,
    input load,
    input [1:0] ena,
    input [99:0] data,
    output [99:0] q
);

// Step 1: Define the Module Interface
// Input and output ports are already defined in the module declaration

// Step 2: Initialize the Shift Register
reg [99:0] shift_reg; // Initialize the shift register

// Step 3: Implement the Load Functionality
always @(posedge clk) begin
    // If the load signal is high, load the input data into the shift register
    if (load) begin
        // Step 3a: Load the input data into the shift register
        shift_reg <= data;
    end else begin
        // Step 4: Implement the Rotation Functionality
        if (ena == 2'b01) begin
            // Step 4a: Rotate the shift register right by one bit
            shift_reg <= {shift_reg[0], shift_reg[99:1]};
        end else if (ena == 2'b10) begin
            // Step 4b: Rotate the shift register left by one bit
            shift_reg <= {shift_reg[98:0], shift_reg[99]};
        end else if (ena == 2'b00 || ena == 2'b11) begin
            // Step 4c: Do not rotate the shift register
            shift_reg <= shift_reg;
        end
    end
end

// Step 6: Assign the Output
assign q = shift_reg; // Assign the output q[99:0] to the rotated shift register data

// Step 7: Add Clock and Reset Logic
// The clock signal is already included in the always block
// No reset signal is provided in the problem statement, so it is not included

endmodule