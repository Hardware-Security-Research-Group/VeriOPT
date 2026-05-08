module TopModule(
    input  clk,
    input  w,
    input  R,
    input  E,
    input  L,
    output reg Q
);

// Step 1: Define the Module Interface
// The module interface has already been defined above, which includes the input and output ports.
// This step is to define the interface of the module, which has been done correctly.

// Step 2: Determine the Sequential Logic
// We will use a reg to store the internal state of the module, and update it on the positive edge of the clock.
// This step is to determine how the sequential logic will be implemented.
reg internal_state;
// Comment for Step 2: Determine the Sequential Logic
// We are using an always @(posedge clk) block to update the internal state of the module.

// Step 3: Implement the Load Logic
// If the load input (L) is asserted, load the data from the input (R) into the internal register.
// This step is to implement the load logic of the module.
always @(posedge clk) begin
    // Step 4: Implement the Shift Logic
    // If the enable input (E) is asserted and the load input (L) is not asserted, shift the data from the previous stage (w) into the internal register.
    // This step is to implement the shift logic of the module.
    if (L) begin
        // Load the data from the input (R) into the internal register.
        internal_state <= R;
    end else if (E) begin
        // Shift the data from the previous stage (w) into the internal register.
        internal_state <= w;
    end
end

// Step 5: Implement the Output Logic
// The output (Q) should be assigned the value of the internal register.
// This step is to implement the output logic of the module.
always @(*) begin
    // Assign the output (Q) the value of the internal register.
    Q <= internal_state;
end

// Step 6: Implement the Register
// We have already implemented the register using a reg variable internal_state, which is updated on the positive edge of the clock.
// This step is to ensure that the register is implemented correctly.
// Comment for Step 6: Implement the Register
// The register has been implemented using a reg variable internal_state, and it is updated on the positive edge of the clock.

endmodule