module TopModule(
    input d,
    input ena,
    output reg q
);

// Step 1: Module declaration is done above.

// Step 2: No internal signals are needed, so no code is required for this step.

// Step 3: Implement D latch logic using an always block
always @(posedge ena or negedge ena) begin
    // Step 3a: If ena is high, assign the value of d to q
    if (ena) begin
        // Implement the D latch logic when ena is high
        q <= d;
    end
    // Step 3b: If ena is low, retain the previous value of q
    // This is implicitly handled by the non-blocking assignment in Verilog
end

// Step 4: Output assignment is handled in the always block above, 
// so no additional code is required for this step.

endmodule