module TopModule (
    input clk,
    input a,
    output reg [2:0] q
);

// Step 2: Register Declaration
// Declare a 3-bit register q to store the output
reg [2:0] q_reg;

// Step 3: Initial Condition
// Initialize q to 4 at the beginning
initial begin
    q_reg = 3'd4;
end

// Step 4: Always Block
// Use a synchronous always block triggered on the rising edge of clk
always @(posedge clk) begin
    // Step 5: Logic for a = 1
    // If a is 1, set q to 4
    if (a == 1) begin
        q_reg <= 3'd4;
    end
    // Step 6: Logic for a = 0
    // If a is 0, increment q by 1 and wrap from 6 to 0
    else begin
        if (q_reg == 3'd6) begin
            q_reg <= 3'd0;
        end else begin
            q_reg <= q_reg + 3'd1;
        end
    end
end

// Step 7: Output Assignment
// Continuously assign the value of q_reg to the output port q
assign q = q_reg;

endmodule