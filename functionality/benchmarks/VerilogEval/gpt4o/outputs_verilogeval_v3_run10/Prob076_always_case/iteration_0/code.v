module TopModule(
    input [2:0] sel,      // 3-bit selection input
    input [3:0] data0,    // 4-bit data input 0
    input [3:0] data1,    // 4-bit data input 1
    input [3:0] data2,    // 4-bit data input 2
    input [3:0] data3,    // 4-bit data input 3
    input [3:0] data4,    // 4-bit data input 4
    input [3:0] data5,    // 4-bit data input 5
    output reg [3:0] out  // 4-bit output
);

// Step 2: Implement the 6-to-1 multiplexer logic
always @(*) begin
    case (sel)
        3'd0: out = data0; // Sub-step 2a: If sel is 0, assign data0 to out
        3'd1: out = data1; // Sub-step 2b: If sel is 1, assign data1 to out
        3'd2: out = data2; // Sub-step 2b: If sel is 2, assign data2 to out
        3'd3: out = data3; // Sub-step 2b: If sel is 3, assign data3 to out
        3'd4: out = data4; // Sub-step 2b: If sel is 4, assign data4 to out
        3'd5: out = data5; // Sub-step 2b: If sel is 5, assign data5 to out
        default: out = 4'd0; // Sub-step 2c: If sel is not 0-5, assign 0 to out
    endcase
end

endmodule