module TopModule(
    input d,
    input ena,
    output reg q
);

// step1: Declare the module TopModule with input ports d, ena, and output port q.
// This has been done at the module declaration.

// step2: Initialize the output port q as a reg type to store the value.
// This has been done at the module declaration.

// step3: Inside an always block, sensitive to the positive edge of ena, 
// assign the value of d to q when ena is high.
// step4: When ena is low, hold the value of q, i.e., do not change it.
always @(posedge ena or negedge ena) 
begin
    // If ena is high, assign the value of d to q.
    if (ena) 
    begin
        // step3: Implement the D latch logic.
        q <= d;
    end 
    // If ena is low, hold the value of q.
    else 
    begin
        // step4: Hold the value of q when ena is low.
        q <= q;
    end
end

endmodule