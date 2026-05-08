module TopModule(
    input d,
    input ena,
    output reg q
);

// Step 1: Declare the module and its ports
// The module name is 'TopModule' as required
// Input ports are d and ena, output port is q

// Step 2: Implement the D latch logic
// The D latch logic will be implemented using an always block
// The always block will be sensitive to the ena signal and the d signal

// Step 3: Write the always block
always @(*) begin
    // When ena is high, the output q should be assigned the value of d
    if (ena) begin
        // Step 3: Assign the value of d to q when ena is high
        q <= d;
    end else begin
        // If ena is low, do not change the value of q
        // This is implicit, as we're using a non-blocking assignment
    end
end

// Step 4: Ensure proper initialization
// In Verilog, reg variables are initialized to 0 by default
// So, no explicit initialization is needed for q

endmodule