module TopModule (
    input clk,       // Clock signal
    input resetn,    // Active-low synchronous reset
    input in,        // Input signal
    output reg out   // Output signal
);

    // Declare four 1-bit registers for the shift register
    reg reg1, reg2, reg3, reg4;

    // Implement sequential logic for the shift register and output assignment
    always @(posedge clk) begin
        // Implement synchronous reset logic
        if (!resetn) begin
            // Fix: If reset is active, set all registers and output to 0
            reg1 <= 1'b0;
            reg2 <= 1'b0;
            reg3 <= 1'b0;
            reg4 <= 1'b0;
            out <= 1'b0; // Reset output to 0
        end else begin
            // Fix: Ensure data is shifted correctly through the registers
            reg1 <= in;       // reg1 gets the value from 'in'
            reg2 <= reg1;     // reg2 gets the value from 'reg1'
            reg3 <= reg2;     // reg3 gets the value from 'reg2'
            reg4 <= reg3;     // reg4 gets the value from 'reg3'
            out <= reg4;      // Fix: Output gets the value from 'reg4' directly
        end
    end

endmodule