// Step 1: Define the module and its ports
module TopModule (
    input  clk,
    input  load,
    input  [1:0] ena,
    input  [99:0] data,
    output [99:0] q
);

// Step 2: Declare internal signals and registers
reg [99:0] q_reg; // internal register to store the current state of the rotator
wire [99:0] q_next; // internal wire to store the next state of the rotator

// Step 3: Implement the load logic
always @(posedge clk) begin
    // Implement the load logic to load the data signal into the q_reg register when load is high
    if (load) begin
        // Load the data signal into the q_reg register
        q_reg <= data;
    end else begin
        // Otherwise, use the next state of the rotator
        q_reg <= q_next;
    end
end

// Step 4: Implement the rotation logic
always @(*) begin
    // Implement the rotation logic based on the ena signal
    case (ena)
        2'b01: begin
            // Rotate the bits of q_reg to the right by one bit
            q_next <= {q_reg[0], q_reg[99:1]};
        end
        2'b10: begin
            // Rotate the bits of q_reg to the left by one bit
            q_next <= {q_reg[98:0], q_reg[99]};
        end
        default: begin
            // Do not rotate the bits when ena is 2'b00 or 2'b11
            q_next <= q_reg;
        end
    endcase
end

// Step 5: Implement the output logic
assign q = q_reg; // Assign the current state of the rotator to the output q signal

endmodule