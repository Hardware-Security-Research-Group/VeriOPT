module TopModule(
    input d,
    input ena,
    output reg q
);

// Step 1: Declare the module (already done above)
// Step 2: Initialize the output variable
initial q = 1'b0; // Initialize q to 0

// Step 3: Implement the D latch logic
always @(posedge ena or negedge ena) // Implement the D latch logic in an always block
begin
    // Check the value of 'ena' and assign 'd' to 'q' accordingly
    if (ena) // If 'ena' is high, assign 'd' to 'q'
    begin
        q <= d; // Assign 'd' to 'q'
    end
    else // If 'ena' is low, retain the current value of 'q'
    begin
        // Do nothing, 'q' will retain its current value
    end
end

// Step 4: Combine the logic (already done above)

endmodule