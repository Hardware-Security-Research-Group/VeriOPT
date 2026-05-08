module TopModule(
    input d,
    input ena,
    output reg q
);
    
    // Step 1: Define the module and its ports
    // The module name is TopModule, and the ports are d, ena, and q
    
    // Step 2: Determine the logic for the D latch
    // A D latch captures the input data (d) when the enable signal (ena) is high
    // When ena is low, the output q retains its previous value
    
    // Step 3: Implement the D latch logic using an always block
    always @(d or ena) begin
        // If ena is high, assign the value of d to q
        // This is the logic for the D latch when ena is high
        if (ena) begin
            // Assign the value of d to q
            q <= d;
        end else begin
            // If ena is low, retain the previous value of q
            // No need to assign anything, q will retain its previous value
            // This is the logic for the D latch when ena is low
        end
    end
    
    // Step 4: Handle the initial condition
    // The initial value of q is undefined, so we need to initialize it
    // We can initialize q to 0 or 1, but it's not specified in the problem
    // For simplicity, let's initialize q to 0
    initial begin
        q = 1'b0;
    end
    
endmodule