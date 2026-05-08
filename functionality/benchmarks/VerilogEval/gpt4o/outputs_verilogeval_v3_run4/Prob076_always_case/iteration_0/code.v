module TopModule (
    input [2:0] sel,      // 3-bit input to select one of the six data inputs
    input [3:0] data0,    // 4-bit data input 0
    input [3:0] data1,    // 4-bit data input 1
    input [3:0] data2,    // 4-bit data input 2
    input [3:0] data3,    // 4-bit data input 3
    input [3:0] data4,    // 4-bit data input 4
    input [3:0] data5,    // 4-bit data input 5
    output reg [3:0] out  // 4-bit output
);

// Implementation of the 6-to-1 multiplexer logic
always @* begin
    case (sel)
        3'b000: out = data0;  // When sel is 0, choose data0
        3'b001: out = data1;  // When sel is 1, choose data1
        3'b010: out = data2;  // When sel is 2, choose data2
        3'b011: out = data3;  // When sel is 3, choose data3
        3'b100: out = data4;  // When sel is 4, choose data4
        3'b101: out = data5;  // When sel is 5, choose data5
        default: out = 4'b0000; // For any other value of sel, output 0
    endcase
end

endmodule