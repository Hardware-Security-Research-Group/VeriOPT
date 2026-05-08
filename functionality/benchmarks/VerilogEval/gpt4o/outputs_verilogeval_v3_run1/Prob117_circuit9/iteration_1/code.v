module TopModule (
    input clk,
    input a,
    output reg [2:0] q
);

    // Step 2: Declare a 3-bit register to store the current value of q
    reg [2:0] q_reg;

    // Step 3: Create an always block sensitive to the positive edge of the clock
    always @(posedge clk) begin
        // Fix: Initialize q_reg to a known value at reset
        if (a) begin
            // Step 4a: If 'a' is 1, set q_reg to 4
            q_reg <= 3'b100;
        end else begin
            // Step 4b: If 'a' is 0, increment q_reg
            if (q_reg == 3'b110) begin
                // Fix: Reset q_reg to 0 if it reaches 6 (3'b110) on the next increment
                q_reg <= 3'b000;
            end else begin
                q_reg <= q_reg + 1;
            end
        end
    end

    // Step 5: Assign the value of q_reg to the output q
    assign q = q_reg;

endmodule