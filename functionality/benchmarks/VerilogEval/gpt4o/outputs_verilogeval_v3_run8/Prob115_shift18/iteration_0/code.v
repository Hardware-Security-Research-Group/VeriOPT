module TopModule (
    input clk,         // Clock signal
    input load,        // Load signal
    input ena,         // Enable signal for shifting
    input [1:0] amount,// Amount to shift (2 bits)
    input [63:0] data, // Data input (64 bits)
    output reg [63:0] q // Output of the shift register (64 bits)
);

    // Step 2: Define Internal Registers
    reg [63:0] q_reg; // Internal register to hold the current shift register contents

    // Step 3: Synchronous Logic for Loading and Shifting
    always @(posedge clk) begin
        // Step 4: Load Logic
        if (load) begin
            // Load the shift register with input data when load is high
            q_reg <= data;
        end
        else if (ena) begin
            // Step 5: Shift Logic
            case (amount)
                2'b00: q_reg <= q_reg << 1;  // Shift left by 1 bit
                2'b01: q_reg <= q_reg << 8;  // Shift left by 8 bits
                2'b10: q_reg <= {q_reg[63], q_reg[63:1]}; // Arithmetic shift right by 1 bit
                2'b11: q_reg <= {{8{q_reg[63]}}, q_reg[63:8]}; // Arithmetic shift right by 8 bits
                default: q_reg <= q_reg; // Default case to handle other states
            endcase
        end
    end

    // Step 6: Output Assignment
    always @(*) begin
        q = q_reg; // Assign the current value of q_reg to output q
    end

endmodule