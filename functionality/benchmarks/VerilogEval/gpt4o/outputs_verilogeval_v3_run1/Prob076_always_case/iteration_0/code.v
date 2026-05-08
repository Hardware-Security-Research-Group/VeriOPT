module TopModule (
    input [2:0] sel,       // 3-bit select input
    input [3:0] data0,     // 4-bit data input 0
    input [3:0] data1,     // 4-bit data input 1
    input [3:0] data2,     // 4-bit data input 2
    input [3:0] data3,     // 4-bit data input 3
    input [3:0] data4,     // 4-bit data input 4
    input [3:0] data5,     // 4-bit data input 5
    output reg [3:0] out   // 4-bit output
);

    // Step 2: Implement the 6-to-1 Multiplexer Logic
    always @(*) begin
        case (sel)
            3'b000: out = data0; // Substep 2a: Assign data0 to out when sel is 000
            3'b001: out = data1; // Substep 2b: Assign data1 to out when sel is 001
            3'b010: out = data2; // Substep 2c: Assign data2 to out when sel is 010
            3'b011: out = data3; // Substep 2d: Assign data3 to out when sel is 011
            3'b100: out = data4; // Substep 2e: Assign data4 to out when sel is 100
            3'b101: out = data5; // Substep 2f: Assign data5 to out when sel is 101
            default: out = 4'b0000; // Substep 2g: Default case, assign 0000 to out
        endcase
    end

endmodule