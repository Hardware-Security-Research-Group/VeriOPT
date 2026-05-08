// Step 1: Define the DFF module at the top level
// This module was previously defined inside the TopModule, but it needs to be defined at the top level
module DFF(
    input clk, 
    input reset, 
    input d, 
    output reg q
);
    // Step 3: D Flip-Flop Instantiation and Synchronization
    // Step 3a: Use always block to trigger DFFs on positive edge of clk
    always @(posedge clk or posedge reset) begin
        // Step 3b: If reset is high, set output of each DFF to zero
        if (reset) begin
            // Step 4: Reset the DFF to zero
            q <= 1'b0;
        end
        // Step 3c: Else, if reset is low, update q with input data d
        else begin
            // Step 5: Update q with input data d
            q <= d;
        end
    end
endmodule

// Now define the TopModule
// Step 1: Module Declaration
module TopModule(
    input clk, 
    input reset, 
    input [7:0] d, 
    output [7:0] q
);

// Step 2b: Instantiate the DFFs
// Step 2b: Connect the clock and reset signals to each DFF
// Fix: Move the DFF module definition to the top level
DFF dff0(clk, reset, d[0], q[0]); // Instantiate DFF for bit 0
DFF dff1(clk, reset, d[1], q[1]); // Instantiate DFF for bit 1
DFF dff2(clk, reset, d[2], q[2]); // Instantiate DFF for bit 2
DFF dff3(clk, reset, d[3], q[3]); // Instantiate DFF for bit 3
DFF dff4(clk, reset, d[4], q[4]); // Instantiate DFF for bit 4
DFF dff5(clk, reset, d[5], q[5]); // Instantiate DFF for bit 5
DFF dff6(clk, reset, d[6], q[6]); // Instantiate DFF for bit 6
DFF dff7(clk, reset, d[7], q[7]); // Instantiate DFF for bit 7

endmodule