module TopModule (
    input [2:0] sel,     // 3-bit select input
    input [3:0] data0,   // 4-bit data input 0
    input [3:0] data1,   // 4-bit data input 1
    input [3:0] data2,   // 4-bit data input 2
    input [3:0] data3,   // 4-bit data input 3
    input [3:0] data4,   // 4-bit data input 4
    input [3:0] data5,   // 4-bit data input 5
    output reg [3:0] out // 4-bit output
);

    // Step 2: Implementing the multiplexer logic
    always @* begin
        case (sel)
            3'd0: out = data0; // Step 2b1: If sel is 0, assign data0 to out
            3'd1: out = data1; // Step 2b2: If sel is 1, assign data1 to out
            3'd2: out = data2; // Step 2b3: If sel is 2, assign data2 to out
            3'd3: out = data3; // Step 2b4: If sel is 3, assign data3 to out
            3'd4: out = data4; // Step 2b5: If sel is 4, assign data4 to out
            3'd5: out = data5; // Step 2b6: If sel is 5, assign data5 to out
            default: out = 4'b0000; // Step 2c: For any other sel, assign 0 to out
        endcase
    end

endmodule