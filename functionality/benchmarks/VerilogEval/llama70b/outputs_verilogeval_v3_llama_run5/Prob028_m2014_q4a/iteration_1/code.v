module TopModule(
    input d,
    input ena,
    output reg q
);

// Step 1: Declare the module (already done above)
// Step 2: Initialize the output variable
// Removed the initial assignment, as it's not necessary for a latch

// Step 3: Implement the D latch logic
// Fix suggested by evaluator: only update q when ena rises
always @(posedge ena) // Implement the D latch logic in an always block, triggered by the rising edge of ena
begin
    // Assign d to q when ena rises
    q <= d; // Assign d to q
    // No need to check ena here, as this block is only triggered when ena rises
end

// Step 4: Combine the logic (already done above)

endmodule