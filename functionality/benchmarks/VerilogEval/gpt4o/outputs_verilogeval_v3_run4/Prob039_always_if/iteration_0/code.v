module TopModule (
    input  a,          // Step 1: Declare input 'a'
    input  b,          // Step 1: Declare input 'b'
    input  sel_b1,     // Step 1: Declare input 'sel_b1'
    input  sel_b2,     // Step 1: Declare input 'sel_b2'
    output out_assign, // Step 1: Declare output 'out_assign'
    output reg out_always // Step 1: Declare output 'out_always' with reg type for use in always block
);

    // Step 2: Implement MUX using assign statement
    assign out_assign = (sel_b1 && sel_b2) ? b : a;
    // 'out_assign' will be assigned 'b' if both 'sel_b1' and 'sel_b2' are true, otherwise 'a'

    // Step 3: Implement MUX using always block
    always @ (a, b, sel_b1, sel_b2) begin
        if (sel_b1 && sel_b2)
            out_always = b; // 'out_always' will be assigned 'b' if both 'sel_b1' and 'sel_b2' are true
        else
            out_always = a; // Otherwise, 'out_always' will be assigned 'a'
    end

endmodule