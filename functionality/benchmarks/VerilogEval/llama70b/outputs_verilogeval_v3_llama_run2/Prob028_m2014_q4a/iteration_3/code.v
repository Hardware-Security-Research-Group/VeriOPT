// Module declaration: Implement a D latch module named TopModule
module TopModule(
    input clk, // Clock signal
    input d, // Input data
    input ena, // Enable signal
    output reg q = 1'b0 // Output q, initialized to 0
);

// Implement D latch logic using an always block
// Fix: Made the always block sensitive to the positive edge of the clock signal
always @(posedge clk) begin
    // If ena is high, assign the value of d to q
    // Fix: Ensured that the output q is only updated when the enable signal ena is high and the clock signal clk is rising
    if (ena) begin
        q <= d; // Assign the value of d to q
    end
    // No else clause is needed, as the value of q will be retained by default
end

// Note: The testbench should be modified to connect the clock signal clk to the TopModule
// This is done in the testbench, not in the module code

endmodule