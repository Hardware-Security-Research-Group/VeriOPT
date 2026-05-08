// Implementation of the 4-bit ring counter
module ring_counter4 (
    input clk,
    input rst,
    output [3:0] q
);

// Step 1: Module Declaration
// The module has been declared with the specified input and output ports

// Step 2: Initialization of Output Vector
// Initialize the output vector q to 4'b0001
reg [3:0] q_reg; // internal register to store the state of the ring counter
initial q_reg = 4'b0001; // initialize q_reg to 4'b0001

// Step 3: D Flip-Flop Implementation
// Implement four D flip-flops with synchronous reset
always @(posedge clk or posedge rst) begin
    if (rst) begin // synchronous reset
        // Step 5: Synchronous Reset
        // Reset the ring counter to the initial state (4'b0001) when the rst input is high
        q_reg <= 4'b0001;
    end else begin
        // Step 4: Shift Register Logic
        // Shift the register left on each clock edge and wrap around the MSB to LSB
        q_reg <= {q_reg[2:0], q_reg[3]};
    end
end

// Step 6: State Sequence Generation
// The ring counter generates the correct state sequence: 0001 → 0010 → 0100 → 1000 → 0001 ...
assign q = q_reg;

endmodule