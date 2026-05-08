// Step 1: Declare the module and its ports
module TopModule(
    input  [2:0] sel,   // 3-bit select input
    input  [3:0] data0,  // 4-bit data input 0
    input  [3:0] data1,  // 4-bit data input 1
    input  [3:0] data2,  // 4-bit data input 2
    input  [3:0] data3,  // 4-bit data input 3
    input  [3:0] data4,  // 4-bit data input 4
    input  [3:0] data5,  // 4-bit data input 5
    // Fix: Change the output port 'out' from 'wire' to 'reg' to allow procedural assignment
    output reg [3:0] out  // 4-bit output
);

// Step 2: Determine the multiplexer logic
// We will use a case statement to select the data input based on the sel value

// Step 3: Implement the case statement
always @(*) begin
    // Step 3: Use a case statement to check the value of sel
    case (sel)
        // Step 3: For each valid sel value, assign the corresponding data input to out
        3'b000: out = data0;  // If sel is 0, assign data0 to out
        3'b001: out = data1;  // If sel is 1, assign data1 to out
        3'b010: out = data2;  // If sel is 2, assign data2 to out
        3'b011: out = data3;  // If sel is 3, assign data3 to out
        3'b100: out = data4;  // If sel is 4, assign data4 to out
        3'b101: out = data5;  // If sel is 5, assign data5 to out
        // Step 4: Handle invalid sel values
        default: out = 4'b0000;  // If sel is not between 0 and 5, assign 0 to out
    endcase
end

endmodule