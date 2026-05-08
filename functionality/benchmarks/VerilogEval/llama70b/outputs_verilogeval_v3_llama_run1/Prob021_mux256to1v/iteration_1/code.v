// Step 1: Define the module interface
module TopModule(
    // Define the input ports
    input [1023:0] in,  // 1024-bit input vector
    input [7:0] sel,    // 8-bit select signal
    // Define the output port
    // Fix: Changed the output port 'out' from 'wire' to 'reg' to allow assignment
    output reg [3:0] out     // 4-bit output
);

// Step 2-5: Calculate the starting and ending indices and assign the selected input to the output
// Step 2: Determine the number of inputs and their organization
// Step 3: Understand the selection logic
// Step 4: Calculate the starting and ending indices of the selected input
// Step 5: Assign the selected input to the output
// Step 6: Implement the module
// Implement the module using the calculated starting and ending indices to select the correct 4-bit input
// from the 1024-bit input vector in
always @(*) begin
    // Assign the selected 4-bit input to the output out
    // The starting index is calculated as (sel * 4) and the ending index is ((sel * 4) + 3)
    // The +: 4 syntax is used to specify a 4-bit wide slice of the input vector in
    out = in[(sel * 4) +: 4];
end

endmodule