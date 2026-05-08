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
    end else if (q == 4'b0000) begin
        // Fix: Transition from initial state 0000 to 0001 on first clock edge
        // after reset is released
        if (rst == 0) begin
            q <= 4'b0001; // initial state transition
        end else begin
            q <= 4'b0000; // stay in initial state until reset is released
        end
    end else begin
        // Fix: Shift left and feed back inverted MSB to LSB for other states
        // to generate the Johnson counter sequence
        q <= {q[2:0], ~q[3]}; // shift left and feed back inverted MSB to LSB
    end
end

// Step 7: Assign the output (already done in the port declaration)
// No additional code needed, as 'q' is already assigned in the port declaration

endmodule