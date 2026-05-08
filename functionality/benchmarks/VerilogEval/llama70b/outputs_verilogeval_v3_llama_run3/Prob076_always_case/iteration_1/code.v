module TopModule(
    input [2:0] sel,
    input [3:0] data0,
    input [3:0] data1,
    input [3:0] data2,
    input [3:0] data3,
    input [3:0] data4,
    input [3:0] data5,
    // Fix: Declare out as a reg instead of a wire to allow assignment
    output reg [3:0] out
);

// Step 1: Module Declaration
// The module is already declared above with the specified input and output ports.

// Step 2: Variable Declarations
// No internal variables or wires are needed for this implementation.

// Step 3: Multiplexer Logic
// Step 4: Output Assignment
// Step 5: Handling Invalid sel Values
// Implement the 6-to-1 multiplexer logic using a case statement
always @(*) begin
    // Step 3: Multiplexer Logic
    // Use a case statement to determine which data input to output based on the value of sel
    case (sel)
        3'b000: out = data0; // Select data0 when sel is 0
        3'b001: out = data1; // Select data1 when sel is 1
        3'b010: out = data2; // Select data2 when sel is 2
        3'b011: out = data3; // Select data3 when sel is 3
        3'b100: out = data4; // Select data4 when sel is 4
        3'b101: out = data5; // Select data5 when sel is 5
        default: out = 4'b0000; // Output 0 when sel is not between 0 and 5
    endcase
    // Step 4: Output Assignment
    // The selected data input is assigned to the out output above.
    // Step 5: Handling Invalid sel Values
    // The default case handles cases where sel is not between 0 and 5.
end

endmodule