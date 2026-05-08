module TopModule(
    input  [2:0] sel,
    input  [3:0] data0,
    input  [3:0] data1,
    input  [3:0] data2,
    input  [3:0] data3,
    input  [3:0] data4,
    input  [3:0] data5,
    output [3:0] out
);

// Step 1: Declare the module TopModule with the given interface
// (Already done in the module declaration above)

// Step 2: Determine the multiplexer logic
// We will use a case statement to implement the multiplexer logic

// Step 3: Implement the multiplexer logic using a case statement
always @(*) begin
    // Use a case statement to select the output based on the sel input
    case (sel)
        3'd0: out = data0; // Select data0 when sel is 0
        3'd1: out = data1; // Select data1 when sel is 1
        3'd2: out = data2; // Select data2 when sel is 2
        3'd3: out = data3; // Select data3 when sel is 3
        3'd4: out = data4; // Select data4 when sel is 4
        3'd5: out = data5; // Select data5 when sel is 5
        default: out = 4'd0; // Output 0 for any other value of sel
    endcase
end

// Step 4: Handle the case where sel is outside the range 0 to 5
// (Already handled in the default case above)

endmodule