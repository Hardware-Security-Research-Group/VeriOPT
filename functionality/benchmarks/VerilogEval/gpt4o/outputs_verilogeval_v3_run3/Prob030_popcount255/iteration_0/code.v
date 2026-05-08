module TopModule (
    input [254:0] in,    // Step 1: Declare the input port as a 255-bit wide vector
    output [7:0] out     // Step 1: Declare the output port as an 8-bit wide vector
);

// Step 2: Declare an 8-bit register to store the count of '1's
reg [7:0] count;
integer i;  // Loop variable for iteration

always @(*) begin
    count = 8'd0;  // Step 2: Initialize the count to zero
    
    // Step 3: Implement the population count logic
    for (i = 0; i < 255; i = i + 1) begin
        if (in[i] == 1'b1) begin
            count = count + 1'b1;  // Increment the count for each '1' found
        end
    end
end

// Step 4: Assign the final count to the output
assign out = count;

endmodule