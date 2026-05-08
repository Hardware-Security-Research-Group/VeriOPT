module TopModule(
    input clk,
    input d,
    input q,
    output reg q_out = 1'b0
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

// FIX: Added a synchronous reset by sampling the reset signal 'q' on the positive edge of the clock 'clk'
reg q_sync;
always @(posedge clk) begin
    // Sample the reset signal 'q' on the positive edge of the clock 'clk'
    q_sync <= q;
    
    // FIX: Use the sampled reset signal 'q_sync' to reset 'q_out' if it is low
    if (~q_sync) begin
        // Reset q_out to 0 when the reset signal q is low
        q_out <= 1'b0;
    end else begin
        // Update q_out with the value of d on the positive edge of clk
        q_out <= d;
    end
end

// FIX: Initialize q_out to 0 to ensure it starts in a known state
initial begin
    q_out <= 1'b0;
end

endmodule