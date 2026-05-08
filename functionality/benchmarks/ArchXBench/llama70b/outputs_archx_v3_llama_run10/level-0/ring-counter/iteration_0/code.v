module ring_counter4 (
    input clk,
    input rst,
    output [3:0] q
);

// Step 1: Declare the module and define the parameters
// No parameters needed for this module

// Step 2: Initialize the output vector `q`
// We will initialize q in the reset logic

// Step 3: Design the synchronous reset logic
// Step 3.1: Create a synchronous reset logic
reg [3:0] q_reg; // internal register for q
always @(posedge clk or posedge rst) begin
    // Step 3.1: Create a synchronous reset logic
    if (rst) begin
        // Initialize q to 4'b0001 when rst is high
        q_reg <= 4'b0001;
    end else begin
        // Step 4: Design the shift register logic
        // Step 4.1: Create a shift register logic
        // Shift the register left and wrap around the MSB to LSB
        q_reg <= {q_reg[2:0], q_reg[3]};
    end
end

// Step 5: Implement the state sequence
// No additional logic needed, the shift register implements the state sequence

// Step 6: Loop indefinitely through the sequence
// No additional logic needed, the feedback loop is implicit in the shift register

// Step 7: Assign the output vector `q`
assign q = q_reg;

endmodule