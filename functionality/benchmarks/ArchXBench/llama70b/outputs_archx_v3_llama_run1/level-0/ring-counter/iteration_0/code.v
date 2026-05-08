// Step 1: Module Declaration
module ring_counter4 (
    input clk,
    input rst,
    output [3:0] q
);

// Step 2: Internal Registers
reg [3:0] q_reg; // Internal registers to hold the state of the ring counter

// Step 3: Reset Logic and Initialization
initial q_reg = 4'b0001; // Initialize the output vector q to 4'b0001

// Step 6: Sequential Logic
always @(posedge clk or posedge rst) begin
    // Step 3: Reset logic: reset q_reg to 4'b0001 when rst is high
    if (rst) begin
        q_reg <= 4'b0001; // Reset q_reg to 4'b0001
    end
    // Step 4: Shift register logic: shift q_reg one position to the left and wrap around the MSB to LSB
    else begin
        q_reg <= {q_reg[2:0], q_reg[3]}; // Shift q_reg one position to the left and wrap around the MSB to LSB
    end
end

// Step 5: Output Assignment
assign q = q_reg; // Assign the value of q_reg to the output q[3:0]

endmodule