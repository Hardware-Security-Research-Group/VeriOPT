module TopModule(
    input clk,
    input d,
    input q,
    output reg q_out
);

// Step 1: Declare the module with the specified input and output ports
// The module should have three input ports: clk, d, and q
// The output should be a single bit, which we name 'q_out'

// Step 2: Implement the logic for a D flip-flop
// A D flip-flop is a sequential logic circuit that captures the value of the input 'd' 
// at the rising edge of the clock 'clk' and stores it in the output 'q_out'
// We will use a reg type variable to store the output 'q_out' since it needs to retain its value between clock cycles

// Step 3: Implement the sequential logic to update the output 'q_out' based on the input 'd' and the clock 'clk'
// The output 'q_out' should be updated only on the positive edge of the clock 'clk'
always @(posedge clk or negedge q) begin
    // Step 4: Determine the reset condition for the D flip-flop
    // We will use the reset signal 'q' to reset the output 'q_out' to 0 when it is low
    if (~q) begin
        // Reset q_out to 0 when the reset signal q is low
        q_out <= 1'b0;
    end else begin
        // Update q_out with the value of d on the positive edge of clk
        q_out <= d;
    end
end

endmodule