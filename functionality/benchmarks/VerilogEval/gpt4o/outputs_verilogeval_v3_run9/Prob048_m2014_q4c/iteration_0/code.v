module TopModule (
    input clk,      // Input clock signal
    input d,        // Input data signal
    input r,        // Input reset signal
    output reg q    // Output q
);

// Step 1: Module Declaration
// The module is already declared with the name 'TopModule' and specified input/output ports

// Step 2: Register Declaration
// Declare a register for storing the output 'q'
// This is already declared in the output port declaration

// Step 3: Always Block for Synchronous Logic
// Create an always block that is sensitive to the positive edge of the clock
always @(posedge clk) begin
    // Step 4: Reset Logic
    // If reset is active (r is high), set q to 0
    if (r) begin
        q <= 1'b0;
    end
    // Step 5: Data Capture Logic
    // If reset is not active, capture the value of 'd' into 'q'
    else begin
        q <= d;
    end
end

endmodule