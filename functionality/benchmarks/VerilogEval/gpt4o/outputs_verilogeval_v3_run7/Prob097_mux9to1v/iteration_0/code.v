module TopModule(
    input  [15:0] a,   // 16-bit input a
    input  [15:0] b,   // 16-bit input b
    input  [15:0] c,   // 16-bit input c
    input  [15:0] d,   // 16-bit input d
    input  [15:0] e,   // 16-bit input e
    input  [15:0] f,   // 16-bit input f
    input  [15:0] g,   // 16-bit input g
    input  [15:0] h,   // 16-bit input h
    input  [15:0] i,   // 16-bit input i
    input  [3:0]  sel, // 4-bit selector
    output [15:0] out  // 16-bit output
);

// Implementation of 16-bit wide, 9-to-1 multiplexer
// Use a continuous assignment with a case statement

assign out = (sel == 4'd0) ? a :          // Case sel=0: Assign input a
             (sel == 4'd1) ? b :          // Case sel=1: Assign input b
             (sel == 4'd2) ? c :          // Case sel=2: Assign input c
             (sel == 4'd3) ? d :          // Case sel=3: Assign input d
             (sel == 4'd4) ? e :          // Case sel=4: Assign input e
             (sel == 4'd5) ? f :          // Case sel=5: Assign input f
             (sel == 4'd6) ? g :          // Case sel=6: Assign input g
             (sel == 4'd7) ? h :          // Case sel=7: Assign input h
             (sel == 4'd8) ? i :          // Case sel=8: Assign input i
             16'hFFFF;                    // Default Case (sel=9 to 15): Assign all bits to '1'

endmodule