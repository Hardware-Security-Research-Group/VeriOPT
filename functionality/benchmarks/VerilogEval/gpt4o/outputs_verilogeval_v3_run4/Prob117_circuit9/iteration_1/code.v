module TopModule (
    input clk,
    input a,
    output reg [2:0] q
);

// Step 2: Register Declaration
// Internal state is managed implicitly by the value of q

// Step 3: Initial State Setup
// Initial block to handle the start of simulation
initial begin
    q = 3'b100; // Initialize q to 4
end

// Always Block for Sequential Logic
always @(posedge clk) begin
    // Fix: Add a reset-like condition to ensure q is initialized
    if (q === 3'bx) begin
        q <= 3'b100; // Initialize q to 4 if undefined
    end else begin
        // Sub-step 1: Condition when 'a' is high
        if (a) begin
            q <= 3'b100; // Keep q at 4 when 'a' is 1
        end
        // Sub-step 2: Condition when 'a' is low
        else begin
            // Increment q by 1
            q <= q + 1;
            // Fix: Ensure wrap-around logic for q
            if (q == 3'b111) begin
                q <= 3'b000; // Reset q to 0 when it reaches 7
            end
        end
    end
end

// Step 5: Output Assignment
// The q register is directly assigned to the output as it's declared as a reg
endmodule