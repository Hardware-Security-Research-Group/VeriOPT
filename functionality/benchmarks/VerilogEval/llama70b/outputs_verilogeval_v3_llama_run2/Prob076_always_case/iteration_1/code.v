module TopModule(
    input [2:0] sel, 
    input [3:0] data0,
    input [3:0] data1,
    input [3:0] data2,
    input [3:0] data3,
    input [3:0] data4,
    input [3:0] data5,
    // Step 1: Declare the module and its ports
    // The module name is TopModule and the ports are declared above.
    // Fix: Declare the output port "out" as a reg instead of a wire
    output reg [3:0] out // Changed wire to reg to allow assignment inside always block
);

// Step 2: Determine the multiplexer logic
// We will use a case statement to check the value of sel and assign the corresponding data input to out.

// Step 3: Implement the case statement
always @(*) begin
    // Step 4: Handle the default case
    // If sel is not between 0 and 5, assign 0 to out.
    out = 4'd0;
    
    // Step 5: Combine the logic into a single always block
    // Use a case statement to check the value of sel and assign the corresponding data input to out.
    case (sel)
        3'd0: out = data0; // Select data0 when sel is 0
        3'd1: out = data1; // Select data1 when sel is 1
        3'd2: out = data2; // Select data2 when sel is 2
        3'd3: out = data3; // Select data3 when sel is 3
        3'd4: out = data4; // Select data4 when sel is 4
        3'd5: out = data5; // Select data5 when sel is 5
    endcase
end

endmodule