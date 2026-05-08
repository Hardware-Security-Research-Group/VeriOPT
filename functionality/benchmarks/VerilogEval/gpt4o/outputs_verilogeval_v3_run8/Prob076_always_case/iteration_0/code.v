module TopModule(
    input [2:0] sel,    // 3-bit input for selecting the data line
    input [3:0] data0,  // 4-bit data input 0
    input [3:0] data1,  // 4-bit data input 1
    input [3:0] data2,  // 4-bit data input 2
    input [3:0] data3,  // 4-bit data input 3
    input [3:0] data4,  // 4-bit data input 4
    input [3:0] data5,  // 4-bit data input 5
    output reg [3:0] out // 4-bit output
);

    // Step 2: Implement combinational logic for the 6-to-1 multiplexer
    always @(*) begin
        // Step 2: Use a case statement to determine output based on sel
        case (sel)
            3'd0: out = data0; // Substep 2a: If sel is 0, assign data0 to out
            3'd1: out = data1; // Substep 2b: If sel is 1, assign data1 to out
            3'd2: out = data2; // Substep 2c: If sel is 2, assign data2 to out
            3'd3: out = data3; // Substep 2d: If sel is 3, assign data3 to out
            3'd4: out = data4; // Substep 2e: If sel is 4, assign data4 to out
            3'd5: out = data5; // Substep 2f: If sel is 5, assign data5 to out
            default: out = 4'b0000; // Substep 2g: Otherwise, assign 0 to out
        endcase
    end

endmodule