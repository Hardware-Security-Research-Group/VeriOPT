module TopModule(
    input [254:0] in, // Step 2: Define the input port as a 255-bit vector
    output reg [7:0] out // Step 2: Define the output port as an 8-bit vector
);

    integer i; // Temporary variable for loop iteration
    reg [7:0] count; // Temporary register to hold the count of '1's

    always @(*) begin
        count = 8'd0; // Initialize count to 0
        // Step 3: Population Count Logic
        for (i = 0; i < 255; i = i + 1) begin
            if (in[i] == 1'b1) begin
                count = count + 1'b1; // Increment count for each '1' in input
            end
        end
        // Step 4: Assign the Count to the Output
        out = count; // Assign the calculated count to the output
    end

endmodule