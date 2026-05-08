module TopModule(
    input wire a,         // Step 1: Declare input a
    input wire b,         // Step 1: Declare input b
    input wire sel_b1,    // Step 1: Declare input sel_b1
    input wire sel_b2,    // Step 1: Declare input sel_b2
    output wire out_assign, // Step 1: Declare output out_assign
    output reg out_always   // Step 1: Declare output out_always
);

// Step 2: Implement the MUX using assign statements
assign out_assign = (sel_b1 && sel_b2) ? b : a;

// Step 3: Implement the MUX using a procedural if statement
always @ (a or b or sel_b1 or sel_b2) begin
    if (sel_b1 && sel_b2) // Step 3.3: Use if statement to check selectors
        out_always = b;   // Select b if both selectors are true
    else
        out_always = a;   // Otherwise, select a
end

endmodule