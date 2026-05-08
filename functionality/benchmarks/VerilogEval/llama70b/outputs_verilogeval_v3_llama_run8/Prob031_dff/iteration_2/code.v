// Step 1: Declare the module and its ports
module TopModule(
    input clk, // clock signal
    input d,   // data input
    output reg q,   // output q
    input rst_n // reset signal (active low)
);

// Step 2: Determine the functionality of the D flip-flop
// A D flip-flop captures the input data 'd' on the positive edge of the clock 'clk' and stores it in its internal state.
// The stored data is then output on the 'q' port.

// Step 3: Implement the D flip-flop logic
// Use a reg type to declare an internal register to store the state of the flip-flop.
reg q_reg; // internal register to store the state of the flip-flop

// Use an always block to describe the sequential logic of the flip-flop.
// Fix: Add a reset mechanism to the TopModule
always @(posedge clk or negedge rst_n) begin
    // Fix: Check if reset is active low
    if (!rst_n) begin
        // Fix: Reset 'q_reg' to 0
        q_reg <= 1'b0;
    end else begin
        // assign input data 'd' to internal register 'q_reg' on positive edge of clock 'clk'
        q_reg <= d;
    end
end

// Step 4: Assign the output 'q'
// Use a continuous assignment statement to assign the value of the internal register to the output 'q'.
// Fix: Assign q_reg to output q
assign q = q_reg; // assign value of internal register 'q_reg' to output 'q'

endmodule