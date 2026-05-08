// Step 1: Module Declaration
module TopModule(
    // Declare input ports a, b, and sel
    input a, 
    input b, 
    input sel, 
    // Declare output port out
    output out
);

// Step 2: Multiplexer Logic
    // Use a conditional statement to check the value of the sel signal
    always @(*) begin
        // If sel is 0, assign the value of a to out
        if (sel == 1'b0) begin
            out = a;
        // If sel is 1, assign the value of b to out
        end else begin
            out = b;
        end
    end

// No additional steps are required for this module

endmodule