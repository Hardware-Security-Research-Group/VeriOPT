module TopModule(
    input [7:0] a, 
    input [7:0] b, 
    input [7:0] c, 
    input [7:0] d, 
    output [7:0] min
);

// Step 1: Declare the module TopModule with the specified interface
// Already done in the module declaration above

// Step 2: Determine the minimum value among the input values
// Compare a and b to find the minimum value between them
reg [7:0] min_ab;
always @(a or b) begin
    // Step 3: Assign the minimum value to the output port min_ab
    if (a < b) begin
        min_ab = a;
    end else begin
        min_ab = b;
    end
end

// Compare the result from step 1 with c to find the minimum value between them
reg [7:0] min_abc;
always @(min_ab or c) begin
    // Step 3: Assign the minimum value to the output port min_abc
    if (min_ab < c) begin
        min_abc = min_ab;
    end else begin
        min_abc = c;
    end
end

// Compare the result from step 2 with d to find the minimum value between them
always @(min_abc or d) begin
    // Step 3: Assign the minimum value to the output port min
    if (min_abc < d) begin
        min = min_abc;
    end else begin
        min = d;
    end
end

endmodule