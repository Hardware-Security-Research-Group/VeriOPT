// Define the TopModule with the specified ports
module TopModule(
    input clk, 
    input [7:0] d, 
    output reg [7:0] q_dut // Renamed output port to q_dut to match the testbench
);

// Step 1: Declare the Module and Ports
// The ports have been declared above.

// Step 2: Define the D Flip-Flops
// No separate register declaration needed, using output port q_dut as the register

// Step 3: Connect the D Flip-Flops
// The data input and clock input connections will be made in the always block.

// Step 4: Define the Output
// The output q_dut has been declared above.

// Step 5: Implement the D Flip-Flop Logic
always @(posedge clk) begin
    // Implement the logic for each DFF, which will store the input data on the positive edge of the clock signal "clk".
    // Use a non-blocking assignment (<=) to assign the output of each DFF to its corresponding output bit in the 8-bit output "q_dut".
    // FIX: Renamed the output port to q_dut to match the testbench
    q_dut[0] <= d[0]; // DFF for bit 0
    q_dut[1] <= d[1]; // DFF for bit 1
    q_dut[2] <= d[2]; // DFF for bit 2
    q_dut[3] <= d[3]; // DFF for bit 3
    q_dut[4] <= d[4]; // DFF for bit 4
    q_dut[5] <= d[5]; // DFF for bit 5
    q_dut[6] <= d[6]; // DFF for bit 6
    q_dut[7] <= d[7]; // DFF for bit 7
end

endmodule