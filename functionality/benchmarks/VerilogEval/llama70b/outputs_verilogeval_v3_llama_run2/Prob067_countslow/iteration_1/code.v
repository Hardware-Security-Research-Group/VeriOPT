// Step 1: Declare the module name as TopModule with the specified input and output ports.
module TopModule(
    input clk,
    input reset,
    input slowena,
    output reg [3:0] q
);

// Step 2: Declare a 4-bit register q to store the count value.
reg [3:0] q_reg; // Renamed 'q' to 'q_reg' to avoid conflicts with output port 'q'

// Step 3: Declare a parameter WIDTH to represent the width of the counter.
parameter WIDTH = 4;

// Step 4: Implement the counter logic using a always block that is triggered on the positive edge of the clock.
always @(posedge clk) begin
    // Step 5: Inside the always block, check if the reset input is high. If it is, reset the counter to 0.
    if (reset) begin
        // Reset the counter to 0.
        q_reg <= 4'd0;
    end else begin
        // Step 6: If the reset input is not high, check if the slowena input is high. If it is, increment the counter.
        if (slowena) begin
            // Check if the counter has reached the maximum value (9).
            if (q_reg == 4'd9) begin
                // Step 7: If the counter reaches 9, reset it to 0 on the next clock cycle.
                q_reg <= 4'd0;
            end else begin
                // Increment the counter.
                q_reg <= q_reg + 4'd1;
            end
        end
    end
end

// Step 8: Assign the value of the counter q_reg to the output port q.
// Fix: Use assign statement to assign the value of q_reg to output port q
assign q = q_reg; // Assign q_reg to output port q to avoid declaration conflicts

endmodule