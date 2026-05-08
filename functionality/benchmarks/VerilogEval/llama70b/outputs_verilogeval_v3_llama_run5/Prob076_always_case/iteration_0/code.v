module TopModule(
    input [2:0] sel,
    input [3:0] data0,
    input [3:0] data1,
    input [3:0] data2,
    input [3:0] data3,
    input [3:0] data4,
    input [3:0] data5,
    output [3:0] out
);

// Step 1: Declare the module TopModule with the specified interface
// (already done in the module declaration)

// Step 2: Determine the multiplexing logic
// We will use a case statement to determine which data input to select based on the value of sel
reg [3:0] out_temp; // temporary output variable

// Step 3: Implement the multiplexing logic
// Use a case statement to assign the selected data input to the output port out
always @(*) begin
    // Step 2-3: Determine and implement the multiplexing logic
    case (sel)
        3'd0: out_temp = data0; // Select data0 when sel is 0
        3'd1: out_temp = data1; // Select data1 when sel is 1
        3'd2: out_temp = data2; // Select data2 when sel is 2
        3'd3: out_temp = data3; // Select data3 when sel is 3
        3'd4: out_temp = data4; // Select data4 when sel is 4
        3'd5: out_temp = data5; // Select data5 when sel is 5
        default: out_temp = 4'd0; // Output 0 for invalid sel values
    endcase
    // Step 4: Handle invalid sel values
    // (already handled in the default case of the case statement)
end

// Step 4: Assign the temporary output to the actual output port
assign out = out_temp;

endmodule