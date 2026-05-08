// Step 1: Define the module and its ports
module johnson_counter4 (
    input clk, // clock signal
    input rst, // synchronous reset signal
    output reg [3:0] q // output vector representing internal state
);

// Step 2: Initialize the internal state
// Fix: Initialize q to 4'b0000 to start the counter from the correct initial state
initial q = 4'b0000; // initialize q to 4'b0000

// Step 3: Design the D flip-flops with synchronous reset
always @(posedge clk or posedge rst) begin
    if (rst) begin // Step 6: Handle the synchronous reset
        // Fix: Reset q to 4'b0000 on rising edge of rst
        q <= 4'b0000; // reset q to 4'b0000 on rising edge of rst
    end else begin
        // Step 4: Implement the shift left and feedback logic
        // Step 5: Implement the state sequence
        // Fix: Handle the initial state transition correctly
        if (q == 4'b0000) begin
            // Transition from initial state 0000 to 0001
            q <= 4'b0001; // initial state transition
        end else begin
            // Shift left and feed back inverted MSB to LSB for other states
            q <= {q[2:0], ~q[3]}; // shift left and feed back inverted MSB to LSB
        end
    end
end

// Step 7: Assign the output (already done in the port declaration)
// No additional code needed, as 'q' is already assigned in the port declaration

endmodule