module TopModule(
    input clk,            // Clock input
    input shift_ena,      // Shift enable input
    input count_ena,      // Count enable input
    input data,           // Data input for the shift register
    output reg [3:0] q    // 4-bit output representing the shift register or counter
);

// Step 1: Register Initialization
// Declare a 4-bit register to hold the current state of the shift register/counter
reg [3:0] shift_reg;

// Step 2: Always Block for Sequential Logic
// Create an always block triggered on the positive edge of the clock
always @(posedge clk) begin
    // Step 3: Shift Register Operation
    // If shift_ena is high, perform the shift operation
    if (shift_ena) begin
        shift_reg <= {shift_reg[2:0], data};  // Shift left and insert data into LSB
    end
    // Step 4: Down Counter Operation
    // Else if count_ena is high, perform the decrement operation
    else if (count_ena) begin
        shift_reg <= shift_reg - 1;  // Decrement the value in the shift register
    end
    // Note: If both shift_ena and count_ena are high, behavior is undefined as per problem statement
end

// Step 5: Output Assignment
// Assign the value of shift_reg to the output q
assign q = shift_reg;

endmodule