module TopModule(
    input clk,
    input [7:0] in,
    output [7:0] pedge
);

// Step 1: Declare the module and its ports
// Module TopModule has been declared with the specified interface

// Step 2: Initialize internal registers and wires
reg [7:0] prev_in; // internal register to store the previous values of the input signal in
reg [7:0] pedge_reg; // internal wire to store the output values of the positive edge detection

// Step 3: Implement the positive edge detection logic
always @(posedge clk) begin
    // For each bit in the input signal in (8 bits):
    for (int i = 0; i < 8; i++) begin
        // Compare the current value of the bit with its previous value
        // If the current value is 1 and the previous value was 0, set the corresponding output bit in pedge to 1
        if (in[i] == 1 && prev_in[i] == 0) begin
            pedge_reg[i] <= 1; // Step 3: Set the corresponding output bit in pedge to 1
        end else begin
            pedge_reg[i] <= 0; // Step 3: Otherwise, set the corresponding output bit in pedge to 0
        end
    end
    // Step 4: Update the internal registers
    prev_in <= in; // Update the internal register to store the current values of the input signal in
end

// Step 5: Assign the output values
assign pedge = pedge_reg; // Assign the output values of the positive edge detection to the output port pedge

endmodule