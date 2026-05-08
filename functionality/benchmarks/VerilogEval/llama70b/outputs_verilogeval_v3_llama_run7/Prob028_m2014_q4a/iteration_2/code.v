module TopModule(
    input d,
    input ena,
    output reg q
);

// Initialize q to 0
initial q = 0;

// step1: Declare the module TopModule with input ports d, ena, and output port q.
// This has been done at the module declaration.

// step2: Initialize the output port q as a reg type to store the value.
// This has been done at the module declaration.

// step3: Inside an always block, sensitive to both d and ena, 
// assign the value of d to q when ena is high.
// Fix: Use a blocking assignment to update q when ena is high.
// The blocking assignment will update q immediately when ena is high.
always @(*) 
begin
    // step3: Implement the D latch logic.
    // Fix: Assign the value of d to q when ena is high.
    if (ena) 
    begin
        // Update q with the value of d when ena is high.
        q = d;
    end 
    // step4: When ena is low, hold the value of q, i.e., do not change it.
    else 
    begin
        // Hold the value of q when ena is low.
        q = q;
    end
end

endmodule