module TopModule (
    input [2:0] in,   // Step 1: Declare the input port 'in' as a 3-bit vector
    output [1:0] out  // Step 1: Declare the output port 'out' as a 2-bit vector
);

    // Step 2: Declare a temporary register to hold the count of '1's
    reg [1:0] count;

    // Step 3: Always block to count the number of '1's in the input vector
    always @(*) begin
        // Initialize count to zero
        count = 2'b00;

        // Check each bit of the input vector and increment count for each '1'
        if (in[0] == 1'b1)
            count = count + 1;
        if (in[1] == 1'b1)
            count = count + 1;
        if (in[2] == 1'b1)
            count = count + 1;
    end

    // Step 4: Assign the value of count to the output
    assign out = count;

endmodule