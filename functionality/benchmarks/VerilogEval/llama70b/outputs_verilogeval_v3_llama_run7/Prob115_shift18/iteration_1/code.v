module TopModule(
    input clk,
    input load,
    input ena,
    input [1:0] amount,
    input [63:0] data,
    output [63:0] q
);

// Step 1: Module Declaration
// Declaring the module named "TopModule" with the given interface

// Step 2: Internal Signal Declaration
// Declaring internal signals to store the current state of the shift register
reg [63:0] q_reg; // 64-bit register to store the current state of the shifter

// Step 3: Load Logic
// Implementing the load logic
always @(posedge clk) begin
    // If load is high, load the data into the shift register (q_reg)
    if (load) begin
        // Load the data into the shift register (q_reg)
        // Fix: Load the data into q_reg when load is high, regardless of the value of ena
        q_reg <= data;
    end else if (ena) begin
        // If ena is high, shift the data in the shift register (q_reg) based on the amount signal
        case (amount)
            // If amount is 2'b00, shift left by 1 bit
            2'b00: q_reg <= {q_reg[62:0], 1'b0};
            // If amount is 2'b01, shift left by 8 bits
            2'b01: q_reg <= {q_reg[55:0], 8'b0};
            // If amount is 2'b10, shift right by 1 bit (arithmetic right shift)
            2'b10: q_reg <= {q_reg[63], q_reg[63:1]};
            // If amount is 2'b11, shift right by 8 bits (arithmetic right shift)
            // Fix: Corrected the shift amount to q_reg[63-7:0] instead of q_reg[63:8]
            2'b11: q_reg <= {8{q_reg[63]}, q_reg[63-7:0]};
            default: q_reg <= q_reg;
        endcase
    end
end

// Step 4: Output Assignment
// Assigning the output q to the current state of the shift register (q_reg)
assign q = q_reg;

// Step 5: Initialize the Shift Register
// Initializing the shift register (q_reg) to a default value (e.g., 0) when the module is reset or powered on
// Fix: Initialize q_reg to 0 when load is high, in addition to the initial block
always @(posedge clk) begin
    if (load) begin
        q_reg <= data;
    end
end
initial q_reg = 64'b0;

endmodule