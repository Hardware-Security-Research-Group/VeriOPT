module TopModule(
    input clk,  // Step 1.2: Define input port for clock
    input d,    // Step 1.2: Define input port for data
    output reg q // Step 1.3: Define output port for the flip-flop state
);

// Step 2: Internal Logic for D Flip-Flop
// Step 2.1: Declare a register to hold the state of the flip-flop
// (This is already done by declaring q as a reg)

// Step 2.2: Implement the always block sensitive to the positive edge of clk
always @(posedge clk) begin
    q <= d; // Step 2.2: Assign input d to register q on positive edge of clk
end

// Step 3: Output Assignment is implicit because q is directly declared as an output reg

endmodule