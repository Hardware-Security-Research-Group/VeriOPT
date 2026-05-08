module clock_div2 (
    input clk,    // System clock input
    input rst,    // Synchronous active-high reset
    output reg clk_out  // Output clock, toggles every rising edge of input clock
);

// Step 2: Register Declaration
// clk_out is declared as a reg in the module header since it will be driven by always block logic

// Step 3 and 4: T Flip-Flop Logic and Synchronous Reset
always @(posedge clk) begin
    if (rst) begin
        // Step 4a: Synchronous Reset Logic
        // Reset clk_out to 0 when rst is high
        clk_out <= 0;  
    end else begin
        // Step 3: Toggle clk_out on each rising edge of clk
        // Step 4b: Continue toggling when rst is not asserted
        clk_out <= ~clk_out;  // Toggle the clk_out signal
    end
end

// Step 5: Output Assignment
// The assignment of clk_out to the output is implicit as it is directly used as an output reg in the module port

endmodule