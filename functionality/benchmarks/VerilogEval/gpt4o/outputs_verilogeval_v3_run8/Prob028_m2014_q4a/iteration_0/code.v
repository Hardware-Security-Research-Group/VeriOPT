module TopModule (
    input d,      // Step 1: Declare input port 'd'
    input ena,    // Step 1: Declare input port 'ena'
    output reg q  // Step 2: Declare output port 'q' as a register
);

// Step 3: Always block for D latch logic
always @ (ena or d) begin
    if (ena) begin
        q <= d;  // If 'ena' is high, assign 'd' to 'q'
    end
    // If 'ena' is low, 'q' retains its value (no else statement needed)
end

// Step 4: Continuous assignment is inherently handled by the always block
// The value of 'q' will reflect the state of the latch due to the always block

endmodule