// Define the module up_counter8
module up_counter8(
    input clk,
    input rst,
    output [7:0] count
);

// Step 1: Define the width of the counter as a parameter
parameter WIDTH = 8;

// Step 2: Declare an 8-bit register to store the current count value
reg [WIDTH-1:0] count_reg;

// Step 3: Always block for clock edge and reset
always @(posedge clk or posedge rst) begin
    // Step 4: Reset logic
    // Reset the counter to 0 when the reset signal is high
    if (rst) begin
        // Step 4a: Set the counter to 0
        count_reg <= 8'd0;
    end else begin
        // Step 5: Increment logic
        // Increment the counter by 1 on each rising edge of the clock
        count_reg <= count_reg + 1'd1;
    end
end

// Step 6: Output assignment
// Assign the current count value to the output port (count[7:0])
assign count = count_reg;

endmodule