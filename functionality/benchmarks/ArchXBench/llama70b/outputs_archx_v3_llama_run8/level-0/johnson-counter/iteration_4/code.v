// Step 1: Define the module and its ports
module johnson_counter4 (
    input clk,
    input rst,
    output [3:0] q
);

// Step 2: Declare the internal signals and registers
reg [3:0] q_reg = 4'b0000; // internal state of the counter, initialized to 0000
// Fix: Initialize q_reg to 4'b0000 to start the sequence correctly
reg first_cycle = 1'b1; // flag to indicate the first clock cycle after reset
// Fix: Add a flag to prevent shifting on the first clock cycle after reset

// Step 3: Implement the synchronous reset
always @(posedge clk or posedge rst) begin
    if (rst) begin // Step 3a: If reset is high, reset q_reg to 4'b0000
        // Fix: Ensure q_reg is reset to 4'b0000 when reset is high
        q_reg <= 4'b0000; // reset q_reg to 4'b0000
        first_cycle <= 1'b1; // reset first_cycle to 1'b1
    end else begin
        // Step 4: Shift left and feed back inverted MSB to LSB
        // Fix: Implement the correct sequence by shifting left and feeding back inverted MSB to LSB
        // The sequence starts with 0000 and shifts left and feeds back the inverted MSB to LSB
        // The sequence repeats every 8 clock cycles: 0000, 0001, 0011, 0111, 1111, 1110, 1100, 1000
        if (first_cycle) begin
            // Fix: Do not shift on the first clock cycle after reset
            first_cycle <= 1'b0;
            // Fix: Set q_reg to 0001 on the first clock cycle after reset
            q_reg <= 4'b0001;
        end else if (q_reg == 4'b1000) begin
            // Fix: Reset the sequence to 0000 after reaching 1000
            q_reg <= 4'b0000; // reset to 0000 after 1000
        end else begin
            // Fix: Shift left and feed back inverted MSB to LSB for other states
            q_reg <= {q_reg[2:0], ~q_reg[3]}; // shift left and feed back inverted MSB to LSB
        end
    end
end

// Step 5: Assign the output
// Fix: Ensure q is assigned the correct value of q_reg
assign q = q_reg; // assign the internal state to the output

endmodule