module TopModule (
    input [254:0] in,  // Define the 255-bit input vector
    output reg [7:0] out // Define the 8-bit output register for the population count
);

// Step 2: Implement the Population Count Logic
integer i; // Loop variable for iterating through the input vector
reg [7:0] count; // Register to keep track of the number of '1's

always @(*) begin
    count = 8'd0; // Initialize the count to zero at the start
    // Iterate over each bit of the 255-bit input vector
    for (i = 0; i < 255; i = i + 1) begin
        if (in[i] == 1'b1) // Check if the current bit is '1'
            count = count + 1'b1; // Increment the count if bit is '1'
    end
    out = count; // Assign the result of the population count to the output
end

endmodule