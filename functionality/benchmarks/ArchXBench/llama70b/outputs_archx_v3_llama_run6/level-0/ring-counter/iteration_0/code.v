// Step 1: Declare the module and ports
module ring_counter4 (
    input clk,
    input rst,
    output [3:0] q
);

// Step 2: Define the internal registers
reg [3:0] q_reg;

// Step 3: Implement the state transition logic
// Step 3a: Initialize the internal registers
initial q_reg = 4'b0001;

// Step 4: Implement the synchronous reset logic and state transition logic
always @ (posedge clk or posedge rst) begin
    if (rst) begin
        // Step 4a: Implement the synchronous reset logic
        // Reset q_reg to 4'b0001 on rising edge of reset signal
        q_reg <= 4'b0001;
    end else begin
        // Step 3b: On each clock edge, shift the register left
        // Step 6: Implement the wrap-around logic
        // When the MSB is 1, wrap around the MSB to LSB by shifting the register left and setting the LSB to 1
        q_reg <= {q_reg[2:0], q_reg[3]};
    end
end

// Step 5: Assign the output
// Assign the value of q_reg to the output q
assign q = q_reg;

endmodule