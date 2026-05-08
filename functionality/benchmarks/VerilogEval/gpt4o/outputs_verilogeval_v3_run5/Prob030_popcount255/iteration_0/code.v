module TopModule (
    input [254:0] in,  // Step 1: Declare the module with a 255-bit input
    output [7:0] out   // Step 1: Declare an 8-bit output for the population count
);

    // Step 2: Internal Variables
    reg [7:0] count;   // Register to accumulate the count of '1's

    integer i; // Loop variable for iterating through the input bits

    // Step 3: Population Count Logic
    always @(*) begin
        count = 8'd0; // Initialize count to zero at the beginning

        // Iterate over all bits in the input vector
        for (i = 0; i < 255; i = i + 1) begin
            if (in[i] == 1'b1) begin
                count = count + 1'b1; // Increment count if the current bit is '1'
            end
        end
    end

    // Step 4: Assign Output
    assign out = count; // Assign the population count to the output

endmodule