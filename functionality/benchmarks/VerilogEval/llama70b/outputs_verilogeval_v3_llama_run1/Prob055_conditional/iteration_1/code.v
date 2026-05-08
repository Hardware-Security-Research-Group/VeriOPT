// Step 1: Module Declaration
// The module TopModule is declared with the specified input and output ports.
// The output port 'min' is declared as a reg type to allow it to be used as an output port.
module TopModule(
    input [7:0] a, 
    input [7:0] b, 
    input [7:0] c, 
    input [7:0] d, 
    output reg [7:0] min // Fix: Declare min as output reg instead of wire
);

// Step 2: Comparison Logic
// Compare a with b and store the result in a temporary variable temp1
reg [7:0] temp1;
always @(a or b) begin
    if (a < b) begin
        // a is less than b, assign a to temp1
        temp1 = a;
    end else begin
        // b is less than or equal to a, assign b to temp1
        temp1 = b;
    end
end

// Compare c with d and store the result in a temporary variable temp2
reg [7:0] temp2;
always @(c or d) begin
    if (c < d) begin
        // c is less than d, assign c to temp2
        temp2 = c;
    end else begin
        // d is less than or equal to c, assign d to temp2
        temp2 = d;
    end
end

// Step 3: Assignment of Minimum Value
// Compare temp1 with temp2 and assign the result to the output port min
always @(temp1 or temp2) begin
    if (temp1 < temp2) begin
        // temp1 is less than temp2, assign temp1 to min
        min = temp1; // Fix: Assign value to min using non-blocking assignment
    end else begin
        // temp2 is less than or equal to temp1, assign temp2 to min
        min = temp2; // Fix: Assign value to min using non-blocking assignment
    end
end

endmodule