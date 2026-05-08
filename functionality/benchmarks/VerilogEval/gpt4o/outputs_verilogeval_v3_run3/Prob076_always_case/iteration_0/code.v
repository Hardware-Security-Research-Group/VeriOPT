module TopModule (
    input [2:0] sel,      // Step 1a: Declare the 3-bit input 'sel'
    input [3:0] data0,    // Step 2a: Declare 4-bit input 'data0'
    input [3:0] data1,    // Step 2a: Declare 4-bit input 'data1'
    input [3:0] data2,    // Step 2a: Declare 4-bit input 'data2'
    input [3:0] data3,    // Step 2a: Declare 4-bit input 'data3'
    input [3:0] data4,    // Step 2a: Declare 4-bit input 'data4'
    input [3:0] data5,    // Step 2a: Declare 4-bit input 'data5'
    output reg [3:0] out  // Step 3a: Declare 4-bit output 'out'
);

    // Step 4a: Implement combinational logic for multiplexer
    always @(*) begin
        case (sel)
            3'b000: out = data0;  // Step 4b.i: Assign 'out' to 'data0' if 'sel' is 0
            3'b001: out = data1;  // Step 4b.ii: Assign 'out' to 'data1' if 'sel' is 1
            3'b010: out = data2;  // Step 4b.iii: Assign 'out' to 'data2' if 'sel' is 2
            3'b011: out = data3;  // Step 4b.iv: Assign 'out' to 'data3' if 'sel' is 3
            3'b100: out = data4;  // Step 4b.v: Assign 'out' to 'data4' if 'sel' is 4
            3'b101: out = data5;  // Step 4b.vi: Assign 'out' to 'data5' if 'sel' is 5
            default: out = 4'b0000; // Step 4c: Assign 'out' to 0 for other 'sel' values
        endcase
    end

endmodule // Step 5a: End of module