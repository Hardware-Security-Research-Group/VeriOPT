// Step 1: Declare the module and its ports
module TopModule(
    input  [2:0] sel,   // 3-bit select signal
    input  [3:0] data0, // 4-bit data input 0
    input  [3:0] data1, // 4-bit data input 1
    input  [3:0] data2, // 4-bit data input 2
    input  [3:0] data3, // 4-bit data input 3
    input  [3:0] data4, // 4-bit data input 4
    input  [3:0] data5, // 4-bit data input 5
    // Fix: Declare out as a reg instead of a wire
    output reg [3:0] out    // 4-bit output
);

// Step 2: Determine the multiplexer logic
// Using a case statement to check the value of sel
// Step 3: Implement the multiplexer logic using a case statement
always @(*) begin
    // Step 4: Consider using a more efficient implementation
    // In this case, a case statement is sufficient
    case (sel)
        3'b000: out = data0; // Select data0 when sel is 0
        3'b001: out = data1; // Select data1 when sel is 1
        3'b010: out = data2; // Select data2 when sel is 2
        3'b011: out = data3; // Select data3 when sel is 3
        3'b100: out = data4; // Select data4 when sel is 4
        3'b101: out = data5; // Select data5 when sel is 5
        default: out = 4'b0000; // Output 0 when sel is not between 0 and 5
    endcase
    // Fix: Now out can be assigned a value because it is declared as a reg
end

// Step 5: Add any necessary reset or initialization logic
// In this case, no reset or initialization logic is required
endmodule