// Step 1: Define the 2-to-1 Multiplexer Module (mux2to1)
module mux2to1 (
    input  [1:0] in, // input signals
    input        sel, // select signal
    output reg   out  // output signal
);
    // Fix: Changed the always block to always @(*) to make it sensitive to all inputs
    always @(*) begin
        // Fix: Modified the logic to correctly implement the 2-to-1 multiplexer
        if (sel == 1'bx) begin
            out = 1'bx;
        end else if (sel == 1'b0) begin
            out = in[0];
        end else begin
            out = in[1];
        end
    end
endmodule

// Step 5: Define the Module Ports and Instantiate the Multiplexers
module mux_4to1 (
    input  [3:0] in, // 4-bit input bus
    input  [1:0] sel, // 2-bit select signal
    output reg    out  // 1-bit output signal
);
    // Fix: Modified the instantiation to correctly handle the case where sel is 2'b10 or 2'b11
    // Instead of using multiple instances of mux2to1, we can use a single always block to implement the 4-to-1 multiplexer
    always @(*) begin
        // Fix: Added a condition to handle the case where sel is X
        if (sel == 2'bx) begin
            out = 1'bx;
        end else if (sel == 2'b00) begin
            // Select the first bit of the input when sel is 2'b00
            out = in[0];
        end else if (sel == 2'b01) begin
            // Select the second bit of the input when sel is 2'b01
            out = in[1];
        end else if (sel == 2'b10) begin
            // Select the third bit of the input when sel is 2'b10
            out = in[2];
        end else if (sel == 2'b11) begin
            // Select the fourth bit of the input when sel is 2'b11
            out = in[3];
        end
    end
endmodule