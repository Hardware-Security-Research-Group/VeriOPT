module TopModule(
    input clk,
    input load,
    input ena,
    input [1:0] amount,
    input [63:0] data,
    output reg [63:0] q
);

// Initialize a 64-bit register and explicitly initialize it to 0
// Fix: Explicitly initialize shift_register to 0 to avoid any potential issues
reg [63:0] shift_register = 64'd0;

always @(posedge clk) begin
    if (load) begin // Check if the load signal is active high
        // Load the data input into the shift register
        // Fix: Reset shift_register to the loaded value when load is active
        shift_register <= data;
        // Reset q to the loaded value
        // Fix: Reset q to the loaded value when load is active
        q <= data;
    end else if (ena) begin // Check if the ena signal is active high
        case (amount)
            2'b00: begin // Shift left by 1 bit
                // Fix: Explicitly specify the width of the expression using bit replication operator
                // to avoid concatenation operand width issue
                shift_register <= {shift_register[62:0], {1{1'b0}}}; // Shift left by 1 bit
            end
            2'b01: begin // Shift left by 8 bits
                // Fix: Explicitly specify the width of the expression using bit replication operator
                // to avoid concatenation operand width issue
                shift_register <= {shift_register[55:0], {8{1'b0}}}; // Shift left by 8 bits
            end
            2'b10: begin // Shift right by 1 bit
                // Arithmetic right shift by 1 bit
                shift_register <= {shift_register[63], shift_register[63:1]};
            end
            2'b11: begin // Shift right by 8 bits
                // Fix: Use bit replication operator to replicate the sign bit
                // to avoid concatenation operand width issue
                shift_register <= {{8{shift_register[63]}}, shift_register[63:8]}; // Arithmetic right shift by 8 bits
            end
        endcase
        // Fix: Assign the shifted value to q in the same always block as the shifting
        q <= shift_register;
    end else begin
        // If ena is not active, do not change shift_register
        // Fix: Keep shift_register unchanged when ena is not active
        shift_register <= shift_register;
        // Fix: Keep q unchanged when ena is not active and load is not active
        if (~load) begin
            q <= q;
        end else begin
            // Fix: Reset q to the loaded value when load is active
            q <= data;
        end
    end
end

// Fix: Add an initial block to reset q and shift_register to 0 when the module is reset
initial begin
    q = 64'd0;
    shift_register = 64'd0;
end

endmodule