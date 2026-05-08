// Step 1: Define the module and its ports
module johnson_counter4 (
    input clk,
    input rst,
    output [3:0] q
);

// Step 2: Declare the internal signals and registers
reg [3:0] q_reg; // internal state of the counter

// Step 3: Initialize the internal state
initial q_reg = 4'b0000; // initialize q_reg to 4'b0000

// Step 4: Implement the synchronous reset
always @(posedge clk or posedge rst) begin
    if (rst) begin // if reset is high
        q_reg <= 4'b0000; // reset q_reg to 4'b0000
    end else begin
        // Step 5: Shift left and feed back inverted MSB to LSB
        q_reg <= {q_reg[2:0], ~q_reg[3]}; // shift left and feed back inverted MSB to LSB
    end
end

// Step 6: Assign the output
assign q = q_reg; // assign the internal state to the output

endmodule