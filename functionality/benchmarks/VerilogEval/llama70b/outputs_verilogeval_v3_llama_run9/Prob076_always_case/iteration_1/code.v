// Step 1: Declare the module and its ports
// Fix: Changed the declaration of 'out' from 'output [3:0] out' to 'output reg [3:0] out'
//       to allow 'out' to be assigned a value in the always block
module TopModule(
    input  [2:0] sel,   // 3-bit select signal
    input  [3:0] data0, // 4-bit data input 0
    input  [3:0] data1, // 4-bit data input 1
    input  [3:0] data2, // 4-bit data input 2
    input  [3:0] data3, // 4-bit data input 3
    input  [3:0] data4, // 4-bit data input 4
    input  [3:0] data5, // 4-bit data input 5
    output reg [3:0] out    // 4-bit output
);

// Step 2: Determine the multiplexing logic
// We will use a case statement to select the corresponding data input based on the value of sel

// Step 3: Implement the case statement or multiplexer logic
// We will use a case statement to check the value of sel and assign the corresponding data input to the output out
always @(*) begin
    // Step 4: Handle invalid sel values
    // When sel is not between 0 and 5, output 0
    case (sel)
        3'b000: out = data0; // If sel is 0, assign data0 to out
        3'b001: out = data1; // If sel is 1, assign data1 to out
        3'b010: out = data2; // If sel is 2, assign data2 to out
        3'b011: out = data3; // If sel is 3, assign data3 to out
        3'b100: out = data4; // If sel is 4, assign data4 to out
        3'b101: out = data5; // If sel is 5, assign data5 to out
        default: out = 4'b0000; // Otherwise, assign 0 to out
    endcase
end

// Step 5: Write the Verilog code
// The above code implements the 6-to-1 multiplexer logic

endmodule