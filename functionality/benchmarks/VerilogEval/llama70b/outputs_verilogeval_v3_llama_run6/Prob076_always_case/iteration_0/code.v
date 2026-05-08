// Step 1: Module Declaration
module TopModule(
    input [2:0] sel, // 3-bit select signal
    input [3:0] data0, // 4-bit data input 0
    input [3:0] data1, // 4-bit data input 1
    input [3:0] data2, // 4-bit data input 2
    input [3:0] data3, // 4-bit data input 3
    input [3:0] data4, // 4-bit data input 4
    input [3:0] data5, // 4-bit data input 5
    output reg [3:0] out // 4-bit output
);

// Step 2: Multiplexer Logic
// Using a case statement to select the corresponding data input
always @(*) begin
    // Step 3: Output Assignment
    // Case statement to select the corresponding data input
    case (sel)
        3'd0: out = data0; // Select data0 when sel is 0
        3'd1: out = data1; // Select data1 when sel is 1
        3'd2: out = data2; // Select data2 when sel is 2
        3'd3: out = data3; // Select data3 when sel is 3
        3'd4: out = data4; // Select data4 when sel is 4
        3'd5: out = data5; // Select data5 when sel is 5
        default: out = 4'd0; // Output 0 when sel is not between 0 and 5
    endcase
end

endmodule