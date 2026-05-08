// Step 1: 2:1 Multiplexer Submodule
module mux_2to1 (
    input sel,    // Selection input
    input d0,     // Data input 0
    input d1,     // Data input 1
    output mux_out // Multiplexer output
);
    // Multiplexer functionality
    assign mux_out = sel ? d1 : d0;
endmodule

// Step 2: Flip-Flop Submodule with Initialization Fix
module flip_flop (
    input d,   // Data input
    input clk, // Clock input
    output reg q // Data output
);
    // Fix: Initialize the flip-flop to a known state
    initial begin
        q = 1'b0; // Initial known state
    end

    // Flip-Flop functionality: On positive edge of clock, update q
    always @(posedge clk) begin
        q <= d;
    end
endmodule

// Step 3: TopModule - combines the multiplexer and flip-flop
module TopModule (
    input clk,    // Clock signal
    input L,      // Load signal
    input q_in,   // Data input for the flip-flop
    input r_in,   // Data input for the multiplexer
    output Q      // Output of the flip-flop
);
    wire mux_out; // Wire to hold multiplexer output

    // Instantiate the 2:1 multiplexer
    mux_2to1 mux (
        .sel(L),
        .d0(q_in),
        .d1(r_in),
        .mux_out(mux_out)
    );

    // Instantiate the flip-flop with initialization
    flip_flop ff (
        .d(mux_out),
        .clk(clk),
        .q(Q)
    );
endmodule