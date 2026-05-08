module TopModule (
    input clk,
    input a,
    output reg [2:0] q
);

// Step 2: Register Declaration
// Internal state is managed implicitly by the value of q
// Initialize q with the initial state when declared
initial begin
    q = 3'b100; // Step 3: Initial State Setup
end

// Step 4: Always Block for Sequential Logic
always @(posedge clk) begin
    // Sub-step 1: Condition when 'a' is high
    if (a) begin
        q <= 3'b100; // Keep q at 4 when 'a' is 1
    end
    // Sub-step 2: Condition when 'a' is low
    else begin
        // Increment q by 1
        q <= q + 1;
        // Reset q to 0 when it reaches 7
        if (q == 3'b111) begin
            q <= 3'b000;
        end
    end
end

// Step 5: Output Assignment
// The q register is directly assigned to the output as it's declared as a reg
endmodule