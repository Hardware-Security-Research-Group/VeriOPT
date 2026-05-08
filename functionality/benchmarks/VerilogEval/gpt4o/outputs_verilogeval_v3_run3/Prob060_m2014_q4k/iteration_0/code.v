module TopModule (
    input clk,       // Clock signal
    input resetn,    // Active-low synchronous reset
    input in,        // Input signal
    output out       // Output signal
);

    // Step 2: Register Declaration
    // Declare four 1-bit registers for the shift register stages
    reg d0, d1, d2, d3;

    // Step 3 and 4: Synchronous Reset and Shift Register Logic
    always @(posedge clk) begin
        if (!resetn) begin
            // If reset is active (low), reset all registers to 0
            d0 <= 1'b0;
            d1 <= 1'b0;
            d2 <= 1'b0;
            d3 <= 1'b0;
        end else begin
            // Shift logic: propagate input through the register chain
            d0 <= in;    // d0 gets the value of input 'in'
            d1 <= d0;    // d1 gets the value of d0
            d2 <= d1;    // d2 gets the value of d1
            d3 <= d2;    // d3 gets the value of d2
        end
    end

    // Step 5: Output Assignment
    // Assign the value of the final register to the output
    assign out = d3;

endmodule