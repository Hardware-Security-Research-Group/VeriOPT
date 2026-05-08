module TopModule(
    input  a,
    input  b,
    input  sel_b1,
    input  sel_b2,
    output out_assign,
    output reg out_always
);

// Step 1.1: Define the module name as TopModule
// Step 1.2: List all input and output ports with their respective bit widths

// Step 2.1: Use the assign statement to continuously assign the value of `a` or `b` to `out_assign`
// Step 2.2: The condition should check if both `sel_b1` and `sel_b2` are true (1), if so, assign `b` to `out_assign`, otherwise assign `a`
assign out_assign = (sel_b1 && sel_b2) ? b : a; // Implementing MUX using assign statement

// Step 3.1: Create an always block that is sensitive to changes in `a`, `b`, `sel_b1`, and `sel_b2`
always @(*) begin
    // Step 3.2: Inside the always block, use an if statement to check the condition that both `sel_b1` and `sel_b2` are true
    // Step 3.3: If the condition is true, assign `b` to `out_always`, otherwise assign `a` to `out_always`
    if (sel_b1 && sel_b2) begin // Check if both select signals are high
        out_always = b; // Assign b to out_always if condition is true
    end else begin
        out_always = a; // Assign a to out_always if condition is false
    end
end

// Step 4.1: Ensure all the steps are correctly implemented within the TopModule
// Step 4.2: Verify that the module has the correct input and output ports as specified

endmodule