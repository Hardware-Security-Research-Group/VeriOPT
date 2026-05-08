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

// step3: Inside an always block, sensitive to the positive edge of ena, 
// assign the value of d to q when ena is high.
// Fix: Use a non-blocking assignment to update q when ena is high.
// The non-blocking assignment will automatically hold the value of q until the next positive edge of ena.
always @(posedge ena) 
begin
    // step3: Implement the D latch logic.
    // Fix: Assign the value of d to q when ena is high.
    q <= d; // This will update q when ena is high and hold its value when ena is low.
end

endmodule