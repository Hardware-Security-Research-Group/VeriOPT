// Step 1: Define the module and its ports
// Fix: Declare 'q' as a reg in the output port declaration
module johnson_counter4 (
    input clk, // clock signal
    input rst, // synchronous reset signal
    output reg [3:0] q // output vector representing internal state
);

// Step 2: Initialize the internal state
// Fix: Removed the internal declaration of 'q' and used the output port 'q' directly
initial q = 4'b0000; // initialize q to 4'b0000

// Step 3: Design the D flip-flops with synchronous reset
always @(posedge clk or posedge rst) begin
    if (rst) begin // Step 6: Handle the synchronous reset
        q <= 4'b0000; // reset q to 4'b0000 on rising edge of rst
    end else begin
        // Step 4: Implement the shift left and feedback logic
        // Step 5: Implement the state sequence
        q <= {q[2:0], ~q[3]}; // shift left and feed back inverted MSB to LSB
    end
end

// Step 7: Assign the output (already done in the port declaration)
// Fix: No additional code needed, as 'q' is already assigned in the port declaration

endmodule