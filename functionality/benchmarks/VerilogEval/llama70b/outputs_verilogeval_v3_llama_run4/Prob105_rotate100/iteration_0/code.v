module TopModule(
    input clk,
    input load,
    input [1:0] ena,
    input [99:0] data,
    output [99:0] q
);

// Step 1: Declare the module TopModule with the specified interface
// Input ports: clk, load, ena (2 bits), data (100 bits)
// Output port: q (100 bits)

// Step 2: Define the internal registers and wires needed to implement the rotator
reg [99:0] q_reg; // 100-bit register to hold the current state of the rotator

// Step 3: Implement the load functionality
// If load is high, load the data into the q_reg register on the positive edge of the clock
always @(posedge clk) begin
    // Step 3: Load the data into the q_reg register if load is high
    if (load) begin
        q_reg <= data;
    end else begin
        // Step 4: Implement the rotation logic
        // Use an always block to calculate the rotated values based on the ena signal
        case (ena)
            2'b01: // Rotate right by one bit
                // Step 4a: Rotate right by one bit (q_right = {q_reg[0], q_reg[99:1]})
                q_reg <= {q_reg[0], q_reg[99:1]};
            2'b10: // Rotate left by one bit
                // Step 4b: Rotate left by one bit (q_left = {q_reg[99:1], q_reg[99]})
                q_reg <= {q_reg[99:1], q_reg[99]};
            default: // Do not rotate
                // Step 4c: Do not rotate (q_no_rotate = q_reg)
                q_reg <= q_reg;
        endcase
    end
end

// Step 6: Assign the output q to the current state of the q_reg register
// Use a continuous assignment statement to assign q to q_reg
assign q = q_reg;

endmodule