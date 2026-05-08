// 1-to-2 Demultiplexer
module demux_1to2 (
    input  in,   // 1-bit data input
    input  sel,  // 1-bit select input
    output out0, // 1-bit output: active when sel = 0
    output out1  // 1-bit output: active when sel = 1
);

    // Step 2: Instantiate the NOT gate
    // Internal wire to hold the inverted value of sel
    wire sel_n;          
    // Invert the sel signal
    assign sel_n = ~sel; 

    // Step 3: Instantiate the AND gates
    // AND gate for out0: should be active when sel is 0
    assign out0 = in & sel_n; 
    // AND gate for out1: should be active when sel is 1
    assign out1 = in & sel;   

endmodule