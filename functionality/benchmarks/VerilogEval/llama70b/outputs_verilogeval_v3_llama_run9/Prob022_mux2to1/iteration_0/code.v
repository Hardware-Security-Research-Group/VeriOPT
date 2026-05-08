// Step 1.1: Declare the module name as TopModule
module TopModule(
    // Step 1.2: Define the input and output ports
    input a, 
    input b, 
    input sel, 
    output reg out // Use reg for the output to assign value inside always block
);

// Step 2.1: Use a conditional statement to determine the output based on the sel signal
always @(*) begin
    // Step 2.2: If sel is 0, assign the value of a to out
    if (sel == 0) begin
        out = a; // Assign the value of a to out
    end
    // Step 2.3: If sel is 1, assign the value of b to out
    else if (sel == 1) begin
        out = b; // Assign the value of b to out
    end
end

// No need for Step 3 as it's handled in the always block above

endmodule