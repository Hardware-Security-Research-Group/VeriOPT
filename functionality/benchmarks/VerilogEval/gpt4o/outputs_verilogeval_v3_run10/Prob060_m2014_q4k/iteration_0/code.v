module TopModule (
    input clk,       // Clock signal
    input resetn,    // Active-low synchronous reset
    input in,        // Input signal
    output reg out   // Output signal
);

    // Step 2: Declare four 1-bit registers for the shift register
    reg reg1, reg2, reg3, reg4;

    // Step 3: Implement sequential logic for the shift register
    always @(posedge clk) begin
        // Step 4: Implement synchronous reset logic
        if (!resetn) begin
            // If reset is active, set all registers to 0
            reg1 <= 1'b0;
            reg2 <= 1'b0;
            reg3 <= 1'b0;
            reg4 <= 1'b0;
        end else begin
            // Else, shift the data through the registers
            reg1 <= in;       // Step 3a: reg1 gets the value from 'in'
            reg2 <= reg1;     // Step 3b: reg2 gets the value from 'reg1'
            reg3 <= reg2;     // Step 3c: reg3 gets the value from 'reg2'
            reg4 <= reg3;     // Step 3d: reg4 gets the value from 'reg3'
        end
    end

    // Step 5: Assign the value of the last register to the output port
    always @(posedge clk) begin
        if (!resetn) begin
            out <= 1'b0;      // Reset output to 0
        end else begin
            out <= reg4;      // Output gets the value from 'reg4'
        end
    end

endmodule