module TopModule(
    input clk,
    input load,
    input [1:0] ena,
    input [99:0] data,
    output [99:0] q
);

// Step 1: Declare the module and its ports
// (already done above)

// Step 2: Define the internal signals and registers
reg [99:0] q_reg; // internal register to store the current state of the rotator

// Step 3: Implement the load functionality
always @(posedge clk) begin
    // Step 3: Load the q_reg with the data input when the load signal is high
    if (load) begin
        q_reg <= data;
    end else begin
        // Step 4: Rotate the q_reg based on the ena signal
        case (ena)
            2'b01: begin
                // Step 4: Rotate the q_reg right by one bit
                q_reg <= {q_reg[0], q_reg[99:1]};
            end
            2'b10: begin
                // Step 4: Rotate the q_reg left by one bit
                q_reg <= {q_reg[98:0], q_reg[99]};
            end
            default: begin
                // Step 4: Do not rotate the q_reg
                q_reg <= q_reg;
            end
        endcase
    end
end

// Step 5: Implement the output logic
assign q = q_reg;

endmodule