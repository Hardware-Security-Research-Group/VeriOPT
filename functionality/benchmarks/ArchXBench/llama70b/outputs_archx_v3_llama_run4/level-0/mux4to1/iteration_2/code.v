// Step 1: Define the 2-to-1 Multiplexer Module (mux2to1)
module mux2to1 (
    input  [1:0] in, // input signals
    input        sel, // select signal
    output reg   out  // output signal
);
    // Fix: Changed the always block to always @(*) to make it sensitive to all inputs
    always @(*) begin
        // Fix: Modified the logic to correctly implement the 2-to-1 multiplexer
        if (sel == 1'b0) begin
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
    // Step 2: Instantiate the First Level of 2-to-1 Multiplexers
    wire u0_out, u1_out; // outputs of first level multiplexers
    // Fix: Modified the instantiation to correctly connect the inputs to the mux2to1 modules
    mux2to1 u0 (.in({in[0], in[1]}), .sel(sel[0]), .out(u0_out)); // select between in[0] and in[1]
    mux2to1 u1 (.in({in[2], in[3]}), .sel(sel[0]), .out(u1_out)); // select between in[2] and in[3]

    // Step 3: Instantiate the Second Level of 2-to-1 Multiplexer
    // Fix: Modified the instantiation to correctly connect the inputs to the mux2to1 module
    mux2to1 u2 (.in({u0_out, u1_out}), .sel(sel[1]), .out(out)); // select between u0_out and u1_out
endmodule