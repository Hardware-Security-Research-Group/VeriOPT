module TopModule (
    input a,          // Input signal a
    input b,          // Input signal b
    input sel_b1,     // First selector for choosing b
    input sel_b2,     // Second selector for choosing b
    output out_assign, // Output for assign-based mux
    output reg out_always // Output for always-based mux
);

    // Step 2: Implement the 2-to-1 Mux using an assign statement
    // Use a conditional operator to select between a and b
    // Choose b if both sel_b1 and sel_b2 are true, otherwise choose a
    assign out_assign = (sel_b1 && sel_b2) ? b : a;

    // Step 3: Implement the 2-to-1 Mux using an always block
    // Use an always block to handle procedural if statement
    always @(*) begin
        if (sel_b1 && sel_b2) begin
            out_always = b; // Choose b if both selectors are true
        end else begin
            out_always = a; // Choose a otherwise
        end
    end

endmodule