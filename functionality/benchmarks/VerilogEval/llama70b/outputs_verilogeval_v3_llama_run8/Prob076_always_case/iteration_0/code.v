module TopModule(
    input  [2:0] sel,   // Step 1: Declare the module and its ports
    input  [3:0] data0, // Step 1: Declare the module and its ports
    input  [3:0] data1, // Step 1: Declare the module and its ports
    input  [3:0] data2, // Step 1: Declare the module and its ports
    input  [3:0] data3, // Step 1: Declare the module and its ports
    input  [3:0] data4, // Step 1: Declare the module and its ports
    input  [3:0] data5, // Step 1: Declare the module and its ports
    output reg [3:0] out  // Step 1: Declare the module and its ports
);

// Step 2: Determine the multiplexing logic
// Step 3: Implement the multiplexing logic
always @(*) begin
    // Step 3: Use a case statement to check the value of sel and assign the corresponding data input to the output out
    case (sel) 
        3'b000: out = data0; // Step 3: If sel is 0, assign data0 to out
        3'b001: out = data1; // Step 3: If sel is 1, assign data1 to out
        3'b010: out = data2; // Step 3: If sel is 2, assign data2 to out
        3'b011: out = data3; // Step 3: If sel is 3, assign data3 to out
        3'b100: out = data4; // Step 3: If sel is 4, assign data4 to out
        3'b101: out = data5; // Step 3: If sel is 5, assign data5 to out
        default: out = 4'b0000; // Step 4: Handle default cases, assign 0 to out if sel is outside the range of 0 to 5
    endcase
end

endmodule