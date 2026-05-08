module TopModule(
    input [2:0] sel,
    input [3:0] data0,
    input [3:0] data1,
    input [3:0] data2,
    input [3:0] data3,
    input [3:0] data4,
    input [3:0] data5,
    // Fix: Changed output type from wire to reg
    output reg [3:0] out
);

// Step 1: Determine the selected data input
// Use a case statement to determine which data input to select based on the value of sel
always @(*) begin
    // Step 2: Output the selected data
    // Assign the selected data input to the output port out
    case(sel)
        3'b000: out = data0; // Select data0 when sel is 0
        3'b001: out = data1; // Select data1 when sel is 1
        3'b010: out = data2; // Select data2 when sel is 2
        3'b011: out = data3; // Select data3 when sel is 3
        3'b100: out = data4; // Select data4 when sel is 4
        3'b101: out = data5; // Select data5 when sel is 5
        // Step 3: Handle invalid sel values
        // If sel is not between 0 and 5, output 0 on the out port
        default: out = 4'b0000; // Output 0 for invalid sel values
    endcase
    // Fix: No need for an explicit assignment, as the case statement handles all possible values of sel
end

endmodule