module TopModule (
    input d,       // Data input
    input ena,     // Enable input
    output reg q   // Output that reflects the state of the latch
);

// Step 2: Register Declaration
// Declare a register to store the state of the D latch
// Note: The output 'q' is declared as a reg, serving as both internal storage and output
reg q_internal;

// Step 3: Always Block Implementation
// Implement an always block sensitive to d and ena signals
always @ (d or ena) begin
    // If ena is high, assign d to q_internal
    if (ena) begin
        q_internal <= d;
    end
    // Else, retain the current value of q_internal
    else begin
        q_internal <= q_internal;
    end
end

// Step 4: Output Assignment
// Directly assign the internal register q_internal to the output q
assign q = q_internal;

endmodule