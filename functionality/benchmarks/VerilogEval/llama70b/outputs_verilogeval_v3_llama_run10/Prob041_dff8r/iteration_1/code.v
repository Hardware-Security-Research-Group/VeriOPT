// Step 1: Declare the module TopModule with the specified interface
module TopModule(
    input clk, 
    input reset, 
    input [7:0] d, 
    output [7:0] q
);

// Step 2: Define the D flip-flops and their behavior
reg q0, q1, q2, q3, q4, q5, q6, q7; // 8 separate D flip-flops

// Step 3: Assign the input data to the D flip-flops
// Step 4: Assign the output of the flip-flops to the output port q
// Step 5: Implement the synchronous reset logic
always @(posedge clk) begin // Changed to only trigger on positive edge of clk
    // Step 5: Implement the synchronous reset logic
    if (!reset) begin // Changed to check for low reset signal
        // If reset is low, reset the flip-flops to zero
        q0 <= 1'd0; // Reset the output to zero
        q1 <= 1'd0;
        q2 <= 1'd0;
        q3 <= 1'd0;
        q4 <= 1'd0;
        q5 <= 1'd0;
        q6 <= 1'd0;
        q7 <= 1'd0;
    end else begin
        // Step 2: Define the D flip-flops and their behavior
        // Step 3: Assign the input data to the D flip-flops
        q0 <= d[0]; // Assign the input data to the output of the flip-flops
        q1 <= d[1];
        q2 <= d[2];
        q3 <= d[3];
        q4 <= d[4];
        q5 <= d[5];
        q6 <= d[6];
        q7 <= d[7];
    end
end

// Step 6: Combine the flip-flops and logic to form the TopModule
assign q = {q7, q6, q5, q4, q3, q2, q1, q0}; // Assign the output of the flip-flops to the output port q

endmodule