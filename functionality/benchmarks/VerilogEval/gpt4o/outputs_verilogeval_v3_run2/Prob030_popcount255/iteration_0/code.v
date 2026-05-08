module TopModule(
    input [254:0] in,    // Step 1: Define the module TopModule with input 'in'
    output reg [7:0] out // Step 1: Define the output 'out' as an 8-bit vector
);

    // Step 2: Declare a counter to keep track of the number of '1's
    integer i;
    reg [7:0] count;  // 8-bit counter to store the population count

    always @(*) begin
        count = 8'b0; // Step 3: Initialize the counter to zero

        // Step 3: Use a for loop to iterate over each bit of the input vector
        for (i = 0; i < 255; i = i + 1) begin
            // Step 3: Check if the current bit is '1'
            if (in[i] == 1'b1) begin
                count = count + 1'b1; // Step 3: Increment the counter if '1' is found
            end
        end

        // Step 4: Assign the counter value to the output
        out = count;
    end

endmodule